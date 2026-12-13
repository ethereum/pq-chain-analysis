---
id: apyusd-093df218-signed-shortcut-lost
format: 2
title: ApyUSD permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x093df218d70ea6036afa26704a1c70d12010b908'
  name: ApyUSD
  label: 'Apyx: aptUSD Token'
  code: verified
  code_url: https://etherscan.io/address/0x8971851e204b525009416268cda59a9e21ef9bc2#code
  proxy_of: '0x8971851e204b525009416268cda59a9e21ef9bc2'
  copies: 2
  family: 18f8dd9b263b42735e3b8b8af8b1c235
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 268
impact: liveness
action: Warn holders that a permit stops working once their account takes real code; a direct approve sets the same
  allowance.
evidence_level: source
checks:
- id: proxy
  code: '0x093df218d70ea6036afa26704a1c70d12010b908'
  is: contract
  bytes: 163
  says: the address holds the proxy code, not the token's logic
  for:
  - notes
- id: impl
  storage: '0x093df218d70ea6036afa26704a1c70d12010b908'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x8971851e204b525009416268cda59a9e21ef9bc2'
  says: the proxy's implementation slot names ApyUSD at 0x8971851e
  for:
  - what
- id: vault
  call: '0x093df218d70ea6036afa26704a1c70d12010b908'
  fn: asset()(address)
  is: '0x15c91ebccb2c659b3a208214a103cbcb9d5f9671'
  says: the token is an ERC-4626 vault over the apxUSD asset
  for:
  - what
- id: permit-recover
  source: '0x8971851e204b525009416268cda59a9e21ef9bc2'
  file: ApyUSD.sol
  lines:
  - 10321
  - 10344
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signature with ECDSA
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x8971851e204b525009416268cda59a9e21ef9bc2'
  file: ApyUSD.sol
  lines:
  - 10339
  - 10341
  has: if (signer != owner)
  says: the recovered address must be the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x8971851e204b525009416268cda59a9e21ef9bc2'
  file: ApyUSD.sol
  line: 220
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library reaches the ecrecover precompile
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x8971851e204b525009416268cda59a9e21ef9bc2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 check for a holder's account
  for:
  - evidence-1
  - what
- id: approve
  call: '0x093df218d70ea6036afa26704a1c70d12010b908'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-writes
  source: '0x8971851e204b525009416268cda59a9e21ef9bc2'
  file: ApyUSD.sol
  lines:
  - 7910
  - 7923
  has: $._allowances[owner][spender] = value;
  says: the allowance is written with no pause or deny-list check on the way
  for:
  - justification
  - what
- id: permit-ok
  call: '0x093df218d70ea6036afa26704a1c70d12010b908'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b10536e15eb300f4d3c38a24ea9aa20d62cf2008e0b6c21d6248cc32ab012416c15b5b63d21b46bcacebd61dc4303823defb18638a649b84dbe4e74e7a95189be'
  is: 0x
  says: a valid permit from an owner without code is accepted today
  for:
  - evidence-2
  - what
- id: permit-foreign
  call: '0x093df218d70ea6036afa26704a1c70d12010b908'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b766cc5f17c4bd4703614a3f28407870a8fc2f53121ed7a1aa17467c0df7013bd64b8ba0ae86f9eaa8d151b4735f10f7417b9dff136062352f63c54d8347aaa9a'
  reverts_with: '0x4b800e46'
  says: a permit signed by another key is refused at the comparison with the holder
  for:
  - evidence-2
- id: supply
  call: '0x093df218d70ea6036afa26704a1c70d12010b908'
  fn: totalSupply()(uint256)
  is: 2099382620281687869469863
  says: shares of this token are outstanding at the block
  for:
  - what
- id: permit-used
  call: '0x093df218d70ea6036afa26704a1c70d12010b908'
  fn: nonces(address)(uint256)
  args:
  - '0x60bbde31cea27557f7b9e6488809013881b03602'
  is: 3
  says: the signer seen in the scan window has used the permit three times here
  for:
  - notes
- id: paused
  call: '0x093df218d70ea6036afa26704a1c70d12010b908'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x093df218, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ApyUSD is an ERC-1967 proxy (implementation 0x8971851e, UUPS, so upgradeable) whose permit recovers
    the holder with OpenZeppelin 5 ECDSA and reverts ERC2612InvalidSigner unless it equals the owner named in the
    call; approve writes the same allowance slot for the caller with no signature; neither ERC-1271 selector is
    in the implementation or the proxy code and there is no other ecrecover site. PQ-19, INFORMATIONAL from LOW:
    only the signed shortcut is lost, by the holder moving its own account to real code, and the direct approve
    still works. The card''s header facts are the proxy''s (proxy_of 0x8971851e, upgradeable yes, code linked at
    the implementation). The study''s replay of 0xf2e24b29 is not cited: its eip8151_signer_delegated run also reverts,
    which the change does not cause. Refuter agreed with no objection.'
- who: "reader-63"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the implementation's permit recovers with ECDSA and requires the owner named in the call (lines 10339-10341), approve writes the same allowance for the caller (7756), no ERC-1271 selector is present, and the proxy's header facts are its own"
  claims: "c148feb806cb469f701ded337451890d5bdba8de84efedd812978d54da67e583"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks re-ran clean, including live calls: a valid permit passes, a foreign-signed one reverts ERC2612InvalidSigner, direct approve returns true, no 1271 selector, permit in use (nonce 3), not paused"
  claims: "c148feb806cb469f701ded337451890d5bdba8de84efedd812978d54da67e583"
related: []
---

## What happens

ApyUSD is a vault share token whose permit lets a holder approve a spender with an ECDSA signature instead of a transaction, and it has shares outstanding. A holder whose account takes real code loses only that signed approval; a direct approve call still sets the same allowance.

## Evidence

- [permit](https://etherscan.io/address/0x8971851e204b525009416268cda59a9e21ef9bc2#code) recovers the signature with ecrecover and requires it to equal the holder in the call; no ERC-1271 check.
- [The token](https://etherscan.io/address/0x093df218d70ea6036afa26704a1c70d12010b908#code) at the block: a permit signed by another key reverts; a valid permit and a direct approve go through.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy (163 bytes) whose implementation slot names ApyUSD at 0x8971851e204b525009416268cda59a9e21ef9bc2, an ERC-4626 vault share token over apxUSD. Its permit comes from OpenZeppelin's ERC20PermitUpgradeable: permit (ApyUSD.sol lines 10321-10344) builds the EIP-712 digest and calls ECDSA.recover, which reaches the ecrecover precompile (line 220); the recovered address must equal the owner named in the call (lines 10339-10341), and the code has no ERC-1271 branch. approve (line 7756) sets the caller's allowance through the same _approve, so the direct route stays. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so only the permit is lost; an EIP-7702 delegation still recovers. The vault is not paused at the block and its shares are outstanding; the permit is in use, the signer 0x60bbde31cea27557f7b9e6488809013881b03602 has nonce 3 at the block and permit is what consumes it (line 10334).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with real code: the implementation holds no isValidSignature selector, and permit compares the recovered address with the owner directly (lines 10338-10341).
- Ruled out: a loss beyond the signature: approve from an address without code returns true at the block, and a valid permit succeeds today for an owner without code, so nothing is locked.
- Ruled out: the dossier's replay of 0xf2e24b293203ef3676b3b974779fb0e98f771f2fb72ef42d259204df330eeae1: it is a Multicall3 aggregate3 whose first call is this permit, but its eip8151_signer_delegated run also reverts, which the change does not cause (a delegation still recovers), so the revert does not show this contract's check failing; not cited, the evidence is source.
- Ruled out: a paused or closed state: paused() is false at the block, and permit never reads the pause or deny-list flags.
- Ruled out: other copies of this code: the row covers 2 addresses, and this card's facts, use and checks are this proxy's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
