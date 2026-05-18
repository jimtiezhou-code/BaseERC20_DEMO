# BaseERC20.sol

Summary:
- Simple ERC20-like token used by the demo.
- Public getters: `name`, `symbol`, `decimals`, `totalSupply`.
- Functions implemented: `balanceOf`, `transfer`, `transferFrom`, `approve`, `allowance`.

Notes:
- Uses simple approve/transferFrom pattern. Be aware of the ERC20 allowance race-condition when changing allowances.

Compile / test (local):
```bash
cd /Users/jim123/Desktop/workdemo
npm install solc@0.8.17 --no-audit --no-fund
node -e "const fs=require('fs'); const solc=require('solc'); const input={language:'Solidity', sources:{ 'BaseERC20.sol':{content:fs.readFileSync('BaseERC20.sol','utf8')} }, settings:{outputSelection:{'*':{'*':['abi','evm.bytecode.object']}}}}; const output=JSON.parse(solc.compile(JSON.stringify(input))); console.log(JSON.stringify(output, null, 2));"
```

ABI / bytecode output (combined JSON) is written to `build/combined.json` when you run the project-level compile script used in this repo.