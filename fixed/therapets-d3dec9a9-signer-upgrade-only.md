---
id: therapets-d3dec9a9-signer-upgrade-only
format: 2
title: Therapets whitelist mint refuses its fixed signer once that key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Fails only if the signer takes real code and the whitelist is on; the owner can switch it off or
  upgrade.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3dec9a9a1fd04402b20333434ee1b46e8c54c2f'
  name: Therapets
  code: verified
  code_url: https://etherscan.io/address/0x3c1c6eb9176ed338ae8e767305830b7da3fd7ee7#code
  proxy_of: '0x3c1c6eb9176ed338ae8e767305830b7da3fd7ee7'
  copies: 1
  upgradeable: 'yes'
  admin: '0x160d6aa85fe0a371f9d0804d6653201557f535be'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Before switching the whitelist on again, check the fixed signer has no real code; if it has, upgrade to
  a new signer first.
evidence_level: source
checks:
- id: signer-const
  source: '0x3c1c6eb9176ed338ae8e767305830b7da3fd7ee7'
  file: contracts/therapets.sol
  line: 15
  has: address private constant verified_signer = 0xA2F2a3d534aAF5FDDCd9F23aF0F4A594Cce376cE;
  says: the trusted signer is a constant in the code
  for:
  - action
  - evidence-1
  - what
- id: gate
  source: '0x3c1c6eb9176ed338ae8e767305830b7da3fd7ee7'
  file: contracts/therapets.sol
  line: 56
  has: require(check(id, signature) == verified_signer, "Whitelist check failed invalid");
  says: with the whitelist on, the recovered address must equal the signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x3c1c6eb9176ed338ae8e767305830b7da3fd7ee7'
  file: contracts/therapets.sol
  line: 212
  has: return ECDSAUpgradeable.recover(digest, signature);
  says: the signature is recovered with ECDSA, with no ERC-1271 branch
  for:
  - evidence-1
  - what
- id: toggle
  source: '0x3c1c6eb9176ed338ae8e767305830b7da3fd7ee7'
  file: contracts/therapets.sol
  lines:
  - 174
  - 175
  has: function setOnlyWhitelisted(bool _state) public onlyOwner {
  says: the owner can switch the whitelist on or off
  for:
  - action
  - justification
  - what
- id: wl-off
  call: '0xd3dec9a9a1fd04402b20333434ee1b46e8c54c2f'
  fn: onlyWhitelisted()(bool)
  is: false
  says: the whitelist is off at the block
  for:
  - what
- id: owner
  call: '0xd3dec9a9a1fd04402b20333434ee1b46e8c54c2f'
  fn: owner()(address)
  is: '0xcdae2f6680fea894bd088377c9a97db79f762bb0'
  says: the contract's owner
  for:
  - evidence-2
- id: owner-live
  nonce: '0xcdae2f6680fea894bd088377c9a97db79f762bb0'
  min: 133
  says: the owner has sent at least 133 transactions
  for:
  - notes
- id: admin-slot
  storage: '0xd3dec9a9a1fd04402b20333434ee1b46e8c54c2f'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000160d6aa85fe0a371f9d0804d6653201557f535be'
  says: the proxy's admin is 0x160d...
  for:
  - evidence-2
- id: upgrade-fn
  selector: '0x160d6aa85fe0a371f9d0804d6653201557f535be'
  fn: upgrade(address,address)
  says: the admin contract has the ProxyAdmin upgrade function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-owner
  call: '0x160d6aa85fe0a371f9d0804d6653201557f535be'
  fn: owner()(address)
  is: '0xcdae2f6680fea894bd088377c9a97db79f762bb0'
  says: the admin contract is owned by the same account as the NFT contract
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xa2f2a3d534aaf5fddcd9f23af0f4a594cce376ce'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d3dec9a9, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Therapets whitelist mint refuses its fixed signer once that key takes real code. Whitelist mints
    check a signature against one signer address fixed in the code. The whitelist is off now, so mints need no signature.
    If that signer took real code while the whitelist is on, mints fail until the owner upgrades or switches it
    off; an EIP-7702 delegation keeps working. Before switching the whitelist on again, check the fixed signer has
    no real code; if it has, upgrade to INFORMATIONAL PQ-17 (confirmed), moved from the old entry. Refuter agree.'
related: []
---

## What happens

Whitelist mints check a signature against one signer address fixed in the code. The whitelist is off now, so mints need no signature. If that signer took real code while the whitelist is on, mints fail until the owner upgrades or switches it off; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x3c1c6eb9176ed338ae8e767305830b7da3fd7ee7#code) requires the recovered address to equal a constant signer while the whitelist is on.
- [The proxy's admin](https://etherscan.io/address/0x160d6aa85fe0a371f9d0804d6653201557f535be#code) can upgrade it; its owner also owns the NFT contract.

## Reviewer notes

### Mechanism

mint (therapets.sol, lines 48-72) skips every check for the owner. For anyone else, while onlyWhitelisted is true, it requires check(id, signature) == verified_signer, a constant (line 15); check recovers the EIP-712 digest with ECDSAUpgradeable.recover (line 212). The constant cannot be changed except by a new implementation: the proxy's admin is a ProxyAdmin whose owner is the contract's owner. setOnlyWhitelisted (lines 174-181) lets the owner switch the signature gate off. At the block the gate is off (onlyWhitelisted false), 323 of 2,222 tokens are minted and the contract holds no ETH. The signer address has no code and has sent no transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: mint, check and _verify have none (lines 48-72, 206-213).
- Ruled out: a path closed for good: the owner is a live account (nonce 133) and can call setOnlyWhitelisted(true) again; the card says the whitelist is off.
- Ruled out: a direct path without a signature: the owner mints without one, and with the whitelist off anyone can mint by paying the cost.
- Ruled out: the implementation 0x3c1c6eb9176ed338ae8e767305830b7da3fd7ee7 is the other address of this code; this card is the proxy in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
