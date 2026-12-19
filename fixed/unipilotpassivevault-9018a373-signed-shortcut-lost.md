---
id: unipilotpassivevault-9018a373-signed-shortcut-lost
format: 2
title: ULP-PILOT/USDC-PV holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for holders whose accounts take real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9018a373dac916864afe62a236bd08f66cec4b2f'
  name: UnipilotPassiveVault
  code: verified
  code_url: https://etherscan.io/address/0x9018a373dac916864afe62a236bd08f66cec4b2f#code
  copies: 7
  family: e979a83b8c4d8ed6100afc0653a95789
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x9018a373dac916864afe62a236bd08f66cec4b2f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x9018a373dac916864afe62a236bd08f66cec4b2f'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x9018a373dac916864afe62a236bd08f66cec4b2f'
  file: '@openzeppelin/contracts/drafts/ERC20Permit.sol'
  line: 40
  has: function permit(address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32
    s)
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x9018a373dac916864afe62a236bd08f66cec4b2f'
  file: '@openzeppelin/contracts/drafts/ERC20Permit.sol'
  line: 57
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9018a373dac916864afe62a236bd08f66cec4b2f'
  file: '@openzeppelin/contracts/drafts/ERC20Permit.sol'
  line: 58
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-recover
  source: '0x9018a373dac916864afe62a236bd08f66cec4b2f'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  line: 67
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile directly with all gas
  for:
  - what
- id: ecdsa-zero
  source: '0x9018a373dac916864afe62a236bd08f66cec4b2f'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  line: 68
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: ECDSA.recover reverts when the recovery returns no address
  for:
  - what
- id: approve-body
  source: '0x9018a373dac916864afe62a236bd08f66cec4b2f'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 134
  - 135
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x9018a373dac916864afe62a236bd08f66cec4b2f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9018a373dac916864afe62a236bd08f66cec4b2f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: vault-contract
  source: '0x9018a373dac916864afe62a236bd08f66cec4b2f'
  file: contracts/UnipilotPassiveVault.sol
  line: 23
  has: contract UnipilotPassiveVault is ERC20Permit, IUnipilotVault {
  says: the vault is an ERC20Permit token
  for:
  - what
- id: mint
  source: '0x9018a373dac916864afe62a236bd08f66cec4b2f'
  file: contracts/UnipilotPassiveVault.sol
  line: 126
  has: _mint(recipient, lpShares);
  says: depositing mints LP shares to the recipient
  for:
  - what
- id: deposit-open
  source: '0x9018a373dac916864afe62a236bd08f66cec4b2f'
  file: contracts/UnipilotPassiveVault.sol
  lines:
  - 74
  - 82
  has: external payable override nonReentrant
  says: deposit is external and guarded only by nonReentrant, open to anyone
  for:
  - notes
- id: supply
  call: '0x9018a373dac916864afe62a236bd08f66cec4b2f'
  fn: totalSupply()(uint256)
  is: '0'
  says: no vault shares exist at the block
  for:
  - what
- id: symbol
  call: '0x9018a373dac916864afe62a236bd08f66cec4b2f'
  fn: symbol()(string)
  is: ULP-PILOT/USDC-PV
  says: the token's symbol is ULP-PILOT/USDC-PV
  for:
  - what
- id: tokens
  call: '0x9018a373dac916864afe62a236bd08f66cec4b2f'
  fn: getVaultInfo()(address,address,uint24,address)
  is:
  - '0x37c997b35c619c21323f3518b9357914e8b99525'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 3000
  - '0xcd1c998d191a0c577b7ccdedc8ba2fbdea3c084e'
  says: the vault's tokens are PILOT and USDC in the fee-3000 pool
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9018a373dac916864afe62a236bd08f66cec4b2f'
  is: '0'
  says: the vault holds no ETH at the block
  for:
  - notes
- id: pilot-balance
  call: '0x37c997b35c619c21323f3518b9357914e8b99525'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9018a373dac916864afe62a236bd08f66cec4b2f'
  is: '0'
  says: the vault holds no PILOT at the block
  for:
  - notes
- id: usdc-balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9018a373dac916864afe62a236bd08f66cec4b2f'
  is: '0'
  says: the vault holds no USDC at the block
  for:
  - notes
- id: ticks
  call: '0x9018a373dac916864afe62a236bd08f66cec4b2f'
  fn: ticksData()(int24,int24,int24,int24)
  is:
  - 0
  - 0
  - 0
  - 0
  says: no liquidity position ticks are set
  for:
  - notes
- id: pool-liquidity
  call: '0xcd1c998d191a0c577b7ccdedc8ba2fbdea3c084e'
  fn: liquidity()(uint128)
  is: '0'
  says: the Uniswap pool has no liquidity at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-9018a373, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-154, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UnipilotPassiveVault: permit recovers with ECDSA and requires the signer to equal the holder
    (ERC20Permit 57-58), while approve sets the caller''s allowance directly (ERC20 134-135). No ERC-1271 selector;
    totalSupply is 0 and the vault holds no ETH, PILOT or USDC at the block, while deposit is open. Re-rated LOW
    to INFORMATIONAL (PQ-19): only permit stops when a holder''s account takes real code; direct approve remains.
    Refuter agreed; no corrections.'
- who: "reader-154"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, DeepSeek: UnipilotPassiveVault permit recovers with ECDSA and requires the signer to equal the holder; approve sets the caller's allowance directly; no ERC-1271 selector is present and no shares exist at the block while deposit is open."
  claims: "28d269219bf23f18f689547fe2c99af2322abb193fa6fd66a6d8fb6abd13e602"
related: []
---

## What happens

This vault share token accepts a permit signed with the holder's ECDSA key. A holder whose account takes real code can no longer use permit, but can still call approve directly; an EIP-7702 delegation keeps working. No shares exist at this block.

## Evidence

- [permit](https://etherscan.io/address/0x9018a373dac916864afe62a236bd08f66cec4b2f#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x9018a373dac916864afe62a236bd08f66cec4b2f#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

UnipilotPassiveVault (contracts/UnipilotPassiveVault.sol, line 23) is an ERC20Permit share token; deposit is external, guarded only by nonReentrant, and mints LP shares to the recipient (line 126). permit (@openzeppelin/contracts/drafts/ERC20Permit.sol, line 40) builds the EIP-712 digest from owner, spender, value, nonce and deadline, recovers the signer with ECDSA.recover (line 57) and requires signer == owner (line 58) before setting the allowance; ECDSA.recover calls ecrecover directly with all gas (ECDSA.sol line 67) and reverts when it returns the zero address (line 68). approve (ERC20.sol lines 134-135) sets the caller's own allowance with no signature. Neither ERC-1271 selector is in the bytecode and the source never asks the holder's account. Under EIP-8151 the recovery returns nothing for an account with real code, so permit reverts for that holder; a delegated account still recovers. At the block totalSupply() is 0, the vault holds 0 ETH, 0 PILOT and 0 USDC, ticksData is zero and the pool has no liquidity; deposit is open to anyone, so the vault is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the bytecode (1626ba7e and 630b135d3f60e11b and 20c13b0b absent), and permit's source has no such branch.
- Ruled out: a fixed gas amount: ECDSA.recover calls the ecrecover precompile directly (ECDSA.sol line 67) with all gas, so nothing here gives the recovery a fixed 3,000 gas.
- Ruled out: another signed function left out: no function in the source recovers a signature except permit and the ECDSA library it calls; the EIP712.sol hit is a comment.
- Ruled out: a stored signer compared with the recovered address: the comparison is with the owner named in the call (ERC20Permit.sol line 58), and approve acts for the caller directly, so this is a signed shortcut beside a direct approve.
- Ruled out: an unused implementation or retired copy: this is a standalone vault with its own immutable tokens and pool, not a proxy or clone; 6 other direct deployments run the code (header copies 7), each its own vault. Here totalSupply() is 0, the vault holds 0 ETH, 0 PILOT and 0 USDC, ticksData is zero and the pool has no liquidity, but deposit is open to anyone and mints shares, so the vault is dormant and its permit path can be opened by a future depositor; the card states that no shares exist at this block.
- Ruled out: a token whose whole supply sits at the zero address: totalSupply() is 0, so no shares exist anywhere at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
