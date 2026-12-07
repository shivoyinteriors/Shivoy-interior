#!/usr/bin/env node

/**
 * 🚀 SHIVOY INTERIORS - AUTOMATED STARTUP SCRIPT
 * 
 * This script will:
 * 1. Check for Node.js and npm
 * 2. Install dependencies
 * 3. Start the development server on http://localhost:8080
 */

const { exec } = require('child_process');
const fs = require('fs');
const path = require('path');

const projectDir = __dirname;

// Color codes for console output
const colors = {
  reset: '\x1b[0m',
  bright: '\x1b[1m',
  green: '\x1b[32m',
  yellow: '\x1b[33m',
  cyan: '\x1b[36m',
  red: '\x1b[31m',
};

function log(color, message) {
  console.log(`${color}${message}${colors.reset}`);
}

function runCommand(command, description) {
  return new Promise((resolve, reject) => {
    log(colors.yellow, `\n⏳ ${description}...`);
    const process = exec(command, { cwd: projectDir });
    
    let stdout = '';
    let stderr = '';
    
    process.stdout.on('data', (data) => {
      stdout += data;
      process.stdout.write(data);
    });
    
    process.stderr.on('data', (data) => {
      stderr += data;
      process.stderr.write(data);
    });
    
    process.on('close', (code) => {
      if (code === 0) {
        log(colors.green, `✓ ${description} completed successfully`);
        resolve(stdout);
      } else {
        reject(new Error(`${description} failed with code ${code}`));
      }
    });
  });
}

async function main() {
  try {
    log(colors.bright + colors.cyan, '\n╔════════════════════════════════════════════════════════════╗');
    log(colors.bright + colors.cyan, '║   🎨 SHIVOY INTERIORS - LOCAL DEVELOPMENT SERVER           ║');
    log(colors.bright + colors.cyan, '╚════════════════════════════════════════════════════════════╝\n');

    // Check Node.js
    await runCommand('node --version', 'Checking Node.js');
    
    // Check npm
    await runCommand('npm --version', 'Checking npm');
    
    // Install dependencies
    await runCommand('npm install', 'Installing dependencies');
    
    log(colors.bright + colors.green, '\n✨ Setup complete! Starting development server...\n');
    
    log(colors.cyan, '════════════════════════════════════════════════════════════');
    log(colors.cyan, '  🌐 Development Server Information:');
    log(colors.cyan, '  ────────────────────────────────────────────────────────');
    log(colors.green, '  📍 Local:   http://localhost:8080');
    log(colors.green, '  🔥 Port:    8080');
    log(colors.green, '  🎨 Framework: React 18 + TypeScript + Vite');
    log(colors.cyan, '════════════════════════════════════════════════════════════\n');
    
    log(colors.yellow, '  💡 Tip: Press Ctrl+C to stop the server\n');
    
    // Start the dev server
    await runCommand('npm run dev', 'Starting development server');
    
  } catch (error) {
    log(colors.red, `\n✗ Error: ${error.message}`);
    process.exit(1);
  }
}

main();
