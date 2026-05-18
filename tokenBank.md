# tokenBank.sol

Summary:
- `TokenBank` accepts deposits of a `BaseERC20` token and tracks per-address deposits in `depositBalances`.
- Functions: `deposit(uint256)`, `withdraw(uint256)`, `getDepositBalance(address)`, `getTotalDeposits()`, `getTokenInfo()`.

Usage:
- Deploy `BaseERC20.sol` first, then deploy `TokenBank` with the token contract address.
- Before calling `deposit`, the user must `approve(tokenBankAddress, amount)` on the token contract.

Compile / test (local):
```bash
cd /Users/jim123/Desktop/workdemo
npm install solc@0.8.17 --no-audit --no-fund
node -e "const fs=require('fs'); const solc=require('solc'); const input={language:'Solidity', sources:{ 'tokenBank.sol':{content:fs.readFileSync('tokenBank.sol','utf8')} }, settings:{outputSelection:{'*':{'*':['abi','evm.bytecode.object']}}}}; const output=JSON.parse(solc.compile(JSON.stringify(input))); console.log(JSON.stringify(output, null, 2));"
```

ABI / bytecode output (combined JSON) is written to `build/combined.json` when you run the project-level compile script used in this repo.