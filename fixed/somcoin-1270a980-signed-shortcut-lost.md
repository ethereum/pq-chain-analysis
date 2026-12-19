---
id: somcoin-1270a980-signed-shortcut-lost
format: 2
title: SomCoin permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve stays open to that holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1270a980c4cca2b379801a0366eb15454c727a55'
  name: SomCoin
  code: verified
  code_url: https://etherscan.io/address/0x1270a980c4cca2b379801a0366eb15454c727a55#code
  copies: 2
  family: acb3190616b45ee1e4e837f277789b34
  upgradeable: 'no'
  admin: '0x720eb7f169f14ee0cd8710bbe39387fe9e1801cd'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve, not permit, once their accounts take real code; an EIP-7702 delegation keeps
  permit working.
evidence_level: source
checks:
- id: recover
  source: '0x1270a980c4cca2b379801a0366eb15454c727a55'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x1270a980c4cca2b379801a0366eb15454c727a55'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 60
  has: if (signer != owner) {
  says: the recovered signer must be the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set
  source: '0x1270a980c4cca2b379801a0366eb15454c727a55'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: _approve(owner, spender, value);
  says: a matching signature sets the holder's allowance
  for:
  - evidence-1
  - what
- id: deadline
  source: '0x1270a980c4cca2b379801a0366eb15454c727a55'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 51
  has: if (block.timestamp > deadline) {
  says: the only time guard on permit is the deadline the signer chose
  for:
  - what
- id: approve
  source: '0x1270a980c4cca2b379801a0366eb15454c727a55'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 122
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: inherits
  source: '0x1270a980c4cca2b379801a0366eb15454c727a55'
  file: contracts/somcoin.sol
  line: 13
  has: contract SomCoin is ERC20, ERC20Burnable, Ownable, ERC20Permit {
  says: the token inherits no pause module
  for:
  - what
- id: code
  code: '0x1270a980c4cca2b379801a0366eb15454c727a55'
  is: contract
  says: the token's code is at the address at the block
  for:
  - what
- id: sel-permit
  selector: '0x1270a980c4cca2b379801a0366eb15454c727a55'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: sel-approve
  selector: '0x1270a980c4cca2b379801a0366eb15454c727a55'
  fn: approve(address,uint256)
  says: the deployed code has approve
  for:
  - evidence-2
  - what
- id: supply
  call: '0x1270a980c4cca2b379801a0366eb15454c727a55'
  fn: totalSupply()(uint256)
  args: []
  is: '10000000000000000000000000'
  says: the token has a supply at this address, so holders exist who could sign a permit
  for:
  - notes
- id: mint-ctor
  source: '0x1270a980c4cca2b379801a0366eb15454c727a55'
  file: contracts/somcoin.sol
  line: 39
  has: _mint(publicSaleWallet,  INITIAL_SUPPLY * 55 / 100);
  says: the constructor mints the supply at this address; the code has no initializer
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
- who: r-1270a980, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SomCoin: permit ECDSA-only, approve the direct twin, no pause, live. PQ-19 migration notice,
    INFORMATIONAL (was LOW). Refuter agreed.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must equal the holder, approve direct; no pause, cap or phase in source; permit selector in code"
  claims: "5906775cc7abe4e4a2e2ff774d07e1427dadb546ad9163af68cd8e22594b62c6"
related: []
---

## What happens

SomCoin is a token whose permit sets an allowance from the holder's ECDSA signature; the holder can also call approve directly. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working. Permit has no pause and runs at the block.

## Evidence

- [permit](https://etherscan.io/address/0x1270a980c4cca2b379801a0366eb15454c727a55#code) recovers the signer with ECDSA and requires it to equal the holder before it sets the allowance.
- [approve](https://etherscan.io/address/0x1270a980c4cca2b379801a0366eb15454c727a55#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 42-65) rejects a passed deadline (line 51), hashes the EIP-712 permit with the holder's nonce, recovers the signer with ECDSA.recover (line 59, which calls ecrecover in ECDSA.sol line 148), requires it to equal the owner argument (line 60) and calls _approve (line 64). approve (ERC20.sol, lines 120-124) does the same _approve for msg.sender. SomCoin (somcoin.sol line 13) inherits ERC20, ERC20Burnable, Ownable and ERC20Permit: no pause, no cap, no window on permit. The owner can only mint and move ownership; nothing it holds gates permit. The only guards are the caller's deadline and the holder's own nonce.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: no isValidSignature, 1626ba7e or 20c13b0b in the source.
- Ruled out: a second recovery: ECDSA.recover in permit is the only call into the ECDSA library outside the library itself.
- Ruled out: a proxy or implementation: no initializer; the constructor mints the supply at this address (somcoin.sol lines 39-43).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
