#!/bin/bash

# Slider Revolution XSS Executive Dashboard Launcher
# CRITICAL VULNERABILITY - Auto-Setup Environment

echo "🚨 CRITICAL SECURITY ALERT: Slider Revolution XSS Chain Attack Analysis"
echo "========================================================================"
echo ""
echo "⚠️  IMMEDIATE THREAT: Your version 6.7.28 is ACTIVELY EXPLOITED"
echo "🎯 IMPACT: 11+ Million WordPress sites at risk of complete takeover"
echo "⏰ ACTION REQUIRED: Patch immediately or face business destruction"
echo ""
echo "This executive dashboard provides:"
echo "• CRITICAL ALERT status and immediate action requirements"
echo "• Chain attack methodology analysis for threat understanding"
echo "• Criminal exploitation perspective showing why this is so dangerous"
echo "• Business destruction scenarios with financial impact analysis"
echo "• Emergency response protocols with step-by-step actions"
echo "• Long-term security strategy for preventing future incidents"
echo ""

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VENV_DIR="$SCRIPT_DIR/security_dashboard_venv"

# Check if Python is available
if ! command -v python3 &> /dev/null; then
    echo "❌ CRITICAL ERROR: Python 3 is required but not installed."
    echo "This is a SECURITY EMERGENCY requiring immediate action."
    echo ""
    echo "Installation commands by platform:"
    echo "Ubuntu/Debian: sudo apt-get install python3 python3-venv python3-tk"
    echo "CentOS/RHEL:   sudo yum install python3 python3-tkinter"
    echo "macOS:         brew install python-tk"
    echo "Windows WSL:   sudo apt-get install python3 python3-venv python3-tk"
    exit 1
fi

# Function to create virtual environment
create_venv() {
    echo "🔧 Creating secure virtual environment for vulnerability analysis..."
    python3 -m venv "$VENV_DIR"
    if [ $? -ne 0 ]; then
        echo "❌ Failed to create virtual environment."
        echo "Security analysis requires isolated environment setup."
        echo "Please ensure python3-venv is installed:"
        echo "sudo apt-get install python3-venv"
        exit 1
    fi
    echo "✅ Secure environment created successfully."
}

# Function to activate virtual environment
activate_venv() {
    source "$VENV_DIR/bin/activate"
    if [ $? -ne 0 ]; then
        echo "❌ Failed to activate secure environment."
        exit 1
    fi
}

# Function to install requirements
install_requirements() {
    echo "📦 Installing security analysis dependencies..."

    # Create requirements file if it doesn't exist
    if [ ! -f "$SCRIPT_DIR/requirements.txt" ]; then
        cat > "$SCRIPT_DIR/requirements.txt" << EOF
# Slider Revolution XSS Analysis Dashboard Requirements
# Secure GUI components for executive briefing
tkinter-tooltip>=1.0.0; python_version>="3.6"
beautifulsoup4>=4.9.0
requests>=2.25.0
lxml>=4.6.0
Pillow>=8.0.0
cryptography>=3.4.0
python-dateutil>=2.8.0
EOF
    fi

    # Install base requirements
    pip install --upgrade pip > /dev/null 2>&1

    # Install security analysis packages
    echo "  Installing secure communication libraries..."
    pip install beautifulsoup4 requests lxml Pillow cryptography python-dateutil > /dev/null 2>&1

    echo "✅ Security analysis environment ready."
}

# Check if virtual environment exists
if [ ! -d "$VENV_DIR" ]; then
    echo "🔍 Secure environment not found. Creating new security analysis environment..."
    create_venv
    activate_venv
    install_requirements
else
    echo "🔍 Using existing secure environment..."
    activate_venv

    # Check if we need to update dependencies
    if [ ! -f "$VENV_DIR/.security_deps_installed" ]; then
        install_requirements
        touch "$VENV_DIR/.security_deps_installed"
    fi
fi

# Verify GUI components are available
echo "🔍 Verifying secure GUI components..."
python3 -c "import tkinter; import tkinter.ttk" 2>/dev/null
if [ $? -ne 0 ]; then
    echo "❌ CRITICAL ERROR: GUI components not available."
    echo "Security dashboard requires graphical interface for executive briefing."
    echo ""
    echo "Please install GUI system packages:"
    echo "Ubuntu/Debian: sudo apt-get install python3-tk"
    echo "CentOS/RHEL:   sudo yum install python3-tkinter"
    echo "macOS:         brew install python-tk"
    echo "Windows WSL:   sudo apt-get install python3-tk"
    deactivate
    exit 1
fi

echo "✅ All security analysis components verified."
echo ""
echo "🚨 LAUNCHING CRITICAL SECURITY DASHBOARD..."
echo "   Environment: $VENV_DIR"
echo "   Python: $(which python3)"
echo "   Analysis Target: Slider Revolution XSS Chain Attack"
echo "   Your Vulnerable Version: 6.7.28"
echo "   Required Secure Version: 6.7.38+"
echo ""
echo "⚠️  WARNING: This vulnerability is being ACTIVELY EXPLOITED"
echo "   Criminal organizations are targeting unpatched installations"
echo "   Every minute of delay increases probability of compromise"
echo ""

# Launch the dashboard
python3 "$SCRIPT_DIR/executive_dashboard.py"

# Deactivate virtual environment
deactivate

echo ""
echo "🛡️ Security analysis session completed."
echo "Virtual environment preserved at: $VENV_DIR"
echo ""
echo "🚨 CRITICAL REMINDER:"
echo "   If you have NOT patched Slider Revolution to version 6.7.38+,"
echo "   your business remains at CRITICAL RISK of complete compromise."
echo ""
echo "   IMMEDIATE ACTIONS REQUIRED:"
echo "   1. Update Slider Revolution plugin NOW"
echo "   2. Review all sliders for malicious JavaScript injection"
echo "   3. Change all WordPress administrative passwords"
echo "   4. Enable two-factor authentication"
echo "   5. Monitor for signs of compromise or data theft"
echo ""
echo "   Your business survival depends on immediate action."