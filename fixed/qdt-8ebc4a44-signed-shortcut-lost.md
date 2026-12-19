---
id: qdt-8ebc4a44-signed-shortcut-lost
format: 2
title: QDT permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks for a holder that moves its account to real code; approve still works for that holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ebc4a44bc5f7aff7bfeb3ddee7347c183d976f7'
  name: QDT
  code: verified
  code_url: https://etherscan.io/address/0x8ebc4a44bc5f7aff7bfeb3ddee7347c183d976f7#code
  copies: 3
  family: ff89877308a6910b28a95d9e88d4e3ae
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to set allowances with approve instead of permit once their account takes real code.
evidence_level: source
checks:
- id: inherits
  source: '0x8ebc4a44bc5f7aff7bfeb3ddee7347c183d976f7'
  file: src/ethereum/QDT.sol
  line: 19
  has: contract QDT is ERC20, ERC20Permit, ERC20Burnable {
  says: QDT is an ERC-20 token with the OpenZeppelin permit extension
  for:
  - what
- id: deadline
  source: '0x8ebc4a44bc5f7aff7bfeb3ddee7347c183d976f7'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 51
  has: if (block.timestamp > deadline) {
  says: permit refuses a signature past its deadline
  for:
  - what
- id: nonce
  source: '0x8ebc4a44bc5f7aff7bfeb3ddee7347c183d976f7'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 55
  has: _useNonce(owner)
  says: permit consumes the holder's next nonce
  for:
  - what
- id: recover
  source: '0x8ebc4a44bc5f7aff7bfeb3ddee7347c183d976f7'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x8ebc4a44bc5f7aff7bfeb3ddee7347c183d976f7'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 60
  - 62
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered signer is the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0x8ebc4a44bc5f7aff7bfeb3ddee7347c183d976f7'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: ecrecover
  source: '0x8ebc4a44bc5f7aff7bfeb3ddee7347c183d976f7'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, which EIP-8151 changes for accounts with real code
  for:
  - what
- id: approve
  source: '0x8ebc4a44bc5f7aff7bfeb3ddee7347c183d976f7'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 123
  has: address owner = _msgSender();
  says: approve sets the allowance of the caller itself, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x8ebc4a44bc5f7aff7bfeb3ddee7347c183d976f7'
  fn: totalSupply()(uint256)
  args: []
  is: '10000000000000000000000000000'
  says: tokens exist at the block, so the token has holders who can use permit
  for:
  - what
- id: sel-permit
  selector: '0x8ebc4a44bc5f7aff7bfeb3ddee7347c183d976f7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code at the address has permit
  for:
  - what
- id: no-1271
  bytecode: '0x8ebc4a44bc5f7aff7bfeb3ddee7347c183d976f7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector, so it never asks a holder's account
  for:
  - what
- id: not-proxy
  storage: '0x8ebc4a44bc5f7aff7bfeb3ddee7347c183d976f7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: the address runs its own code'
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
- who: r-8ebc4a44, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): QDT''s permit checks ECDSA only against
    the holder; approve does the same directly. Live: no owner or pause, with the full supply in circulation. The
    refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA/ecrecover and needs signer == owner (ERC20Permit.sol:59-62, ECDSA.sol:190); approve (ERC20.sol:120-123) stays; no 1271, no override, supply exists"
  claims: "29037aaeca3cba611676e948463d737baa117c3bd33066063fd0aec47d66a435"
related: []
---

## What happens

QDT is an ERC-20 token with holders; its permit, live at the block, sets an allowance from the holder's ECDSA signature before a deadline. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve still sets the allowance by a direct call.

## Evidence

- [permit](https://etherscan.io/address/0x8ebc4a44bc5f7aff7bfeb3ddee7347c183d976f7#code) requires the ECDSA-recovered signer to equal the holder; approve sets the allowance for the caller.

## Reviewer notes

### Mechanism

QDT inherits ERC20, ERC20Permit and ERC20Burnable and overrides neither permit nor approve. permit (ERC20Permit.sol, lines 42-65) reverts after the deadline, consumes the holder's nonce, recovers the signer with ECDSA.recover over the EIP-712 hash and reverts unless it equals the holder, then calls _approve. ECDSA.tryRecover calls ecrecover (ECDSA.sol, line 190) and never asks the account through ERC-1271. Under EIP-8151 a holder whose account has real code recovers nothing, so permit reverts for it; approve (ERC20.sol, lines 120-123) sets the same allowance for the caller. The path has no state guard besides the per-holder nonce, which only counts up, so it is live while tokens exist. The constructor mints the whole supply once; there is no owner, pause or later mint in the source.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit uses ECDSA.recover only (ERC20Permit.sol line 59, ECDSA.sol line 190), and the runtime code lacks the ERC-1271 selector.
- Ruled out: a proxy implementation not in use: the constructor mints the supply at this address (QDT.sol line 51) and the EIP-1967 implementation slot is empty.
- Ruled out: a rated issue: the recovery forwards all gas through ECDSA.recover, so no gas amount is fixed in the code; the permit is checked in the same call that uses it, so nobody relies on it later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
