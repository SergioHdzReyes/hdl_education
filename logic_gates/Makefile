SRC = logic_gates.v tb_logic_gates.v

OUT = sim

WAVE = waves.vcd

IVERILOG = iverilog
VVP = vvp
GTK = gtkwave

all: run wave

run: $(SRC)
	@echo "⏳ Compiling..."
	$(IVERILOG) -o $(OUT) $(SRC)
	@echo "🚀 Executing simulation..."
	$(VVP) $(OUT)

wave:
	@if [ -f $(WAVE) ]; then \
		echo "📊 Openning GTKWave..."; \
		$(GTK) $(WAVE) & \
	else \
		echo "⚠️  File $(WAVE) not found. Execute 'make run' first."; \
	fi

clean:
	rm -f $(OUT) $(WAVE)
	@echo "🧹 Cleaning complete."
