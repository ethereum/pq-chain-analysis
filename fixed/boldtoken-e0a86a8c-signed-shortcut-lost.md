---
id: boldtoken-e0a86a8c-signed-shortcut-lost
format: 2
title: USDaf holders lose the signed permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder whose account takes real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe0a86a8c60014848be39484123547804b9c0f41f'
  name: BoldToken
  project: asymmetry-finance
  code: verified
  code_url: https://etherscan.io/address/0xe0a86a8c60014848be39484123547804b9c0f41f#code
  copies: 10
  family: 502a16a738c2bd4433fdb459fff9ae19
  upgradeable: 'no'
  admin: '0x285e3b1e82f74a99d07d2ad25e159e75382bb43b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve directly before their account takes real code; permit stops for accounts with real
  code.
evidence_level: source
checks:
- id: name
  call: '0xe0a86a8c60014848be39484123547804b9c0f41f'
  fn: name()(string)
  is: Asymmetry stablecoin
  says: the token's on-chain name names Asymmetry
  for:
  - project
  - what
- id: symbol
  call: '0xe0a86a8c60014848be39484123547804b9c0f41f'
  fn: symbol()(string)
  is: USDaf
  says: the token's symbol is USDaf
  for:
  - what
- id: team-line
  source: '0xe0a86a8c60014848be39484123547804b9c0f41f'
  file: src/BoldToken.sol
  line: 20
  has: _NAME = "Asymmetry stablecoin";
  says: the verified source names the team Asymmetry
  for:
  - project
- id: permit-recover
  source: '0xe0a86a8c60014848be39484123547804b9c0f41f'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer from the signature with ECDSA
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0xe0a86a8c60014848be39484123547804b9c0f41f'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-selector
  selector: '0xe0a86a8c60014848be39484123547804b9c0f41f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code carries the permit function
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0xe0a86a8c60014848be39484123547804b9c0f41f'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  line: 136
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: a holder sets an allowance by calling approve itself, with no signature
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: all-gas
  source: '0xe0a86a8c60014848be39484123547804b9c0f41f'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin, which forwards all gas
  for:
  - notes
- id: no-1271
  selector: '0xe0a86a8c60014848be39484123547804b9c0f41f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 signature check
  for:
  - notes
- id: no-pause
  selector: '0xe0a86a8c60014848be39484123547804b9c0f41f'
  fn: paused()
  absent: true
  says: the code holds no pause function
  for:
  - notes
- id: supply-zero
  call: '0xe0a86a8c60014848be39484123547804b9c0f41f'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token has no supply at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0xe0a86a8c60014848be39484123547804b9c0f41f'
  fn: owner()(address)
  is: '0x285E3b1E82f74A99D07D2aD25e159E75382bB43B'
  says: the owner at the block is a non-zero address
  for:
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0x285e3b1e82f74a99d07d2ad25e159e75382bb43b'
  min: 1
  says: the owner account's transaction count is above zero
  for:
  - evidence-3
  - what
- id: set-branch
  source: '0xe0a86a8c60014848be39484123547804b9c0f41f'
  file: src/BoldToken.sol
  lines:
  - 40
  - 45
  has: ) external override onlyOwner {
  says: only the owner can set the branch addresses
  for:
  - evidence-3
  - what
- id: mint-gate
  source: '0xe0a86a8c60014848be39484123547804b9c0f41f'
  file: src/BoldToken.sol
  lines:
  - 113
  - 118
  has: borrowerOperationsAddresses[msg.sender] || activePoolAddresses[msg.sender]
  says: only an address the owner set as borrower operations or active pool can mint
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x285e3b1e82f74a99d07d2ad25e159e75382bb43b'
  is: empty
  says: the owner account holds no code, so its key sends the transactions
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e0a86a8c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USDaf (BoldToken) 0xe0a86a8c, verified source read at the block: permit recovers the holder with
    ECDSA and reverts unless the recovered address is the owner named in the call, and the code has no ERC-1271
    selector; approve sets the caller''s own allowance and needs no signature. The token has zero supply and no
    calls in 90 days, and the owner (0x285e, an EOA) can open minting through setBranchAddresses, so the card states
    the state it read. PQ-19 migration notice, INFORMATIONAL rather than the study''s LOW: a holder loses only the
    signed route by moving its own account to real code, and approve keeps working. The refuter agreed with no objection.
    The project slug rests on the token''s on-chain name ''Asymmetry stablecoin'' and its verified source line.
    Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: permit recovers the holder with ECDSA and requires the named owner, the token has zero supply and no calls, and approve keeps working."
  claims: "d2f3c8b25a54ab9aa07d8e0957f1fcdd8ccdc011e800906fbe8fbcdbca292ea6"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: permit recovers with ECDSA and requires the named owner, approve needs no signature, and the card states the zero supply and no calls it read."
  claims: "d2f3c8b25a54ab9aa07d8e0957f1fcdd8ccdc011e800906fbe8fbcdbca292ea6"
related: []
---

## What happens

USDaf is Asymmetry's stablecoin; permit sets an allowance from the holder's ECDSA signature. A holder whose account takes real code loses the signed path; approve still works, and an EIP-7702 delegation keeps it. Supply is zero at this block; its owner can still set the minting addresses.

## Evidence

- [permit](https://etherscan.io/address/0xe0a86a8c60014848be39484123547804b9c0f41f#code) recovers the signer with ECDSA and reverts unless it equals the owner; approve needs no signature.
- [approve](https://etherscan.io/address/0xe0a86a8c60014848be39484123547804b9c0f41f#code) sets an allowance from the caller with no signature, so a holder whose account takes real code keeps this path.
- [Supply](https://etherscan.io/address/0xe0a86a8c60014848be39484123547804b9c0f41f) is zero at this block; the owner, an account with no code, has sent transactions and can set the minting addresses.

## Reviewer notes

### Mechanism

The address is the token itself, not a proxy: a Liquity-style BoldToken for Asymmetry's USDaf built on OpenZeppelin ERC20Permit. permit (ERC20Permit.sol lines 49-68) builds the EIP-712 digest, recovers the signer with ECDSA.recover (line 64), which calls the ecrecover builtin with all remaining gas (ECDSA.sol line 139), and reverts with 'ERC20Permit: invalid signature' unless the recovered address equals the owner named in the call (line 65), then sets the allowance (line 67). There is no ERC-1271 branch. approve (ERC20.sol line 136) sets an allowance for msg.sender with no signature, so a holder whose account takes real code keeps that path. At block 26,438,999 the supply is 0 (totalSupply), no transaction called the token in the 90 days to the block, and it holds no ETH. The owner is 0x285E3b1E82f74A99D07D2aD25e159E75382bB43B, an EOA that has sent transactions; setBranchAddresses (BoldToken.sol lines 40-57, onlyOwner) is how an address gets the right to mint (mint at lines 68-71, checked at 113-118). The code has no pause.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover calls the ecrecover builtin, which forwards all gas (ECDSA.sol line 139), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path: the token code carries no isValidSignature selector, and permit only recovers ECDSA.
- Ruled out: a signature another party already holds and the contract checks later: permit sets the allowance in the same call and stores no signature.
- Ruled out: a pause that could switch the signed path off: the code has no pause function.
- Ruled out: a replay: the study lists no replay of this code, so the card rests on the verified source and the chain reads.
- Ruled out: an implementation or a proxy: this address is the token itself with no proxy; the row stands for 10 addresses, and this card reads this address's state.
- Ruled out: value at stake today: the supply is 0 and the address holds no ETH, so the card states the dormancy instead of a live loss.
- Ruled out: a second signed path: permit is the only function in the source that recovers a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
