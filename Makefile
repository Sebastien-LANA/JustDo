# Nom de l'exécutable
TARGET = JustDo.gb

# Compilateur
LCC = lcc

# Répertoires
SRC_DIR = src
OBJ_DIR = obj

# Fichiers sources et objets
SRC = $(shell find $(SRC_DIR) -type f -name "*.c")
OBJ = $(SRC:$(SRC_DIR)/%.c=$(OBJ_DIR)/%.o)

# Include
INCLUDE_DIRS = $(shell find $(SRC_DIR) -type f -name "*.h" -exec dirname {} \; | sort -u)
INCLUDE = $(addprefix -iquote,$(INCLUDE_DIRS))

# Règle principale
all: $(TARGET)	

# Création de l'exécutable
$(TARGET): $(OBJ)
	$(LCC) $(OBJ) -o $@
	@echo "Compilation terminée : $@"

# Compilation des fichiers objets
$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c
	@mkdir -p $(dir $@)
	$(LCC) $(INCLUDE) -c $< -o $@

# Nettoyage
clean:
	rm -rf $(OBJ_DIR)

fclean: clean
	rm -f $(TARGET)

re: fclean all

run: all
	$(TARGET)

.PHONY: all clean fclean re run