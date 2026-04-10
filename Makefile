# Makefile for Biosphere 2 Reports Collection

.PHONY: all master clean clean-all individual help

# Default target
all: master

# Compile master document
master:
	@echo "Compiling master document..."
	@mkdir -p out
	pdflatex -interaction=nonstopmode -output-directory=out biosphere2_master.tex || true
	pdflatex -interaction=nonstopmode -output-directory=out biosphere2_master.tex || true
	@echo "Master document compiled: out/biosphere2_master.pdf"

# Compile all individual reports
individual:
	@echo "Compiling individual reports..."
	@cd Reports/2020/TroySepulvedaSolway && pdflatex -interaction=nonstopmode standalone.tex || true
	@cd Reports/2020/SalayOgrenLiu && pdflatex -interaction=nonstopmode standalone.tex || true
	@cd Reports/2025/DierdorffPoonawala && pdflatex -interaction=nonstopmode standalone.tex || true
	@cd Reports/2025/LachMolina && pdflatex -interaction=nonstopmode standalone.tex || true
	@cd Reports/2025/NagireddyBhakta && pdflatex -interaction=nonstopmode standalone.tex || true
	@echo "All individual reports compiled"

# Compile specific report
ocean2020:
	@cd Reports/2020/TroySepulvedaSolway && pdflatex -interaction=nonstopmode standalone.tex || true

soil2020:
	@cd Reports/2020/SalayOgrenLiu && pdflatex -interaction=nonstopmode standalone.tex || true

enso2025:
	@cd Reports/2025/DierdorffPoonawala && pdflatex -interaction=nonstopmode standalone.tex || true

rainforest2025:
	@cd Reports/2025/LachMolina && pdflatex -interaction=nonstopmode standalone.tex || true

basalt2025:
	@cd Reports/2025/NagireddyBhakta && pdflatex -interaction=nonstopmode standalone.tex || true

# Clean auxiliary files
clean:
	@echo "Cleaning auxiliary files..."
	@rm -f *.aux *.log *.toc *.out *.lof *.lot
	@rm -f out/*.aux out/*.log out/*.toc out/*.out out/*.lof out/*.lot
	@find Reports -name "*.aux" -delete
	@find Reports -name "*.log" -delete
	@find Reports -name "*.out" -delete
	@echo "Cleaned auxiliary files"

# Clean all generated files including PDFs
clean-all: clean
	@echo "Cleaning all generated files..."
	@rm -f out/biosphere2_master.pdf
	@find Reports -name "*.pdf" -delete
	@echo "Cleaned all files"

# Display help
help:
	@echo "Biosphere 2 Reports - Makefile Help"
	@echo ""
	@echo "Available targets:"
	@echo "  make              - Compile master document (default)"
	@echo "  make master       - Compile master document with all reports"
	@echo "  make individual   - Compile all individual reports"
	@echo "  make ocean2020    - Compile Ocean Heat Exchange report (2020)"
	@echo "  make soil2020     - Compile Soil Thermodynamic Balance report (2020)"
	@echo "  make enso2025     - Compile ENSO Variability report (2025)"
	@echo "  make rainforest2025 - Compile CO2 Rainforest report (2025)"
	@echo "  make basalt2025   - Compile CO2 Basalt report (2025)"
	@echo "  make clean        - Remove auxiliary files (.aux, .log, etc.)"
	@echo "  make clean-all    - Remove all generated files including PDFs"
	@echo "  make help         - Display this help message"
