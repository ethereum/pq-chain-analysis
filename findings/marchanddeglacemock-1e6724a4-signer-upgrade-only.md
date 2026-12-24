---
id: marchanddeglacemock-1e6724a4-signer-upgrade-only
format: 2
title: Token sale passes stop if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the signer takes real code, buyers lose the sale; they cannot make it vouch, and only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e6724a47b62ed89e1e74b119b127f593b53f3b8'
  name: MarchandDeGlaceMock
  code: verified
  code_url: https://etherscan.io/address/0xe5585c269b67dc918487fc6da9bb7598d4249edc#code
  proxy_of: '0xe5585c269b67dc918487fc6da9bb7598d4249edc'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf953c3d475dc0a9877329f71e2ce3d2519a519a2'
value:
  usd: 729
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: If you reopen the sale, upgrade it to a new signer key before the current signer's account takes real code.
evidence_level: source
checks:
- id: imm
  source: '0xe5585c269b67dc918487fc6da9bb7598d4249edc'
  file: contracts/token_sale/MarchandDeGlace.sol
  line: 120
  has: address public immutable SIGNER;
  says: the signer is an immutable, set once at deployment; no function writes it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: buy-whale
  source: '0xe5585c269b67dc918487fc6da9bb7598d4249edc'
  file: contracts/token_sale/MarchandDeGlace.sol
  line: 281
  has: _requireWhale(_signature, SIGNER);
  says: buyWhale requires a pass signed by SIGNER
  for:
  - evidence-1
  - what
- id: buy-dolphin
  source: '0xe5585c269b67dc918487fc6da9bb7598d4249edc'
  file: contracts/token_sale/MarchandDeGlace.sol
  line: 320
  has: _requireDolphin(_signature, SIGNER);
  says: buyDolphin requires a pass signed by SIGNER
  for:
  - evidence-1
  - what
- id: recover
  source: '0xe5585c269b67dc918487fc6da9bb7598d4249edc'
  file: contracts/token_sale/functions/SignatureFunctions.sol
  line: 13
  has: return _recover(_getWitness(true, _whale), _signature) == _signer;
  says: the pass is accepted only if the recovered address equals the signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xe5585c269b67dc918487fc6da9bb7598d4249edc'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 107
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile, with no ERC-1271 path
  for:
  - evidence-1
  - what
- id: signer
  call: '0x1e6724a47b62ed89e1e74b119b127f593b53f3b8'
  fn: SIGNER()(address)
  is: '0x1aF41728737f8bC40E9eA1a9E1A3b19F4Db3Bdf9'
  says: the signer key is set
  for:
  - what
- id: signer-code
  code: '0x1af41728737f8bc40e9ea1a9e1a3b19f4db3bdf9'
  is: empty
  says: the signer's account has no code at the block, so its passes count today
  for:
  - what
- id: upgrade
  source: '0x1e6724a47b62ed89e1e74b119b127f593b53f3b8'
  file: solc_0.7/proxy/EIP173Proxy.sol
  lines:
  - 61
  - 63
  has: function upgradeTo(address newImplementation) external onlyOwner
  says: the proxy's owner can replace the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x1e6724a47b62ed89e1e74b119b127f593b53f3b8'
  fn: owner()(address)
  is: '0xF953c3d475dc0a9877329F71e2CE3d2519a519A2'
  says: the proxy owner (also the sale's admin) is set
  for:
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xf953c3d475dc0a9877329f71e2ce3d2519a519a2'
  is: empty
  says: the owner is an account with no code
  for:
  - evidence-2
- id: owner-live
  nonce: '0xf953c3d475dc0a9877329f71e2ce3d2519a519a2'
  min: 273
  says: the owner has sent transactions
  for:
  - evidence-2
  - what
- id: closed
  call: '0x1e6724a47b62ed89e1e74b119b127f593b53f3b8'
  fn: poolTwoEndTime()(uint256)
  is: '1631547926'
  says: the last round ended on 2021-09-13
  for:
  - what
- id: closed-1
  call: '0x1e6724a47b62ed89e1e74b119b127f593b53f3b8'
  fn: isPoolOneOpen()(bool)
  is: 'false'
  says: the whale round is closed
  for:
  - what
- id: closed-2
  call: '0x1e6724a47b62ed89e1e74b119b127f593b53f3b8'
  fn: isPoolTwoOpen()(bool)
  is: 'false'
  says: the dolphin round is closed
  for:
  - what
- id: not-paused
  call: '0x1e6724a47b62ed89e1e74b119b127f593b53f3b8'
  fn: paused()(bool)
  is: 'false'
  says: the sale is not paused
  for:
  - what
- id: reopen
  source: '0xe5585c269b67dc918487fc6da9bb7598d4249edc'
  file: contracts/token_sale/MarchandDeGlace.sol
  lines:
  - 236
  - 241
  has: poolTwoEndTime = _poolTwoEndTime;
  says: the admin (the proxy owner) can set a new end time for a round
  for:
  - action
  - what
- id: withdraw-eth
  source: '0xe5585c269b67dc918487fc6da9bb7598d4249edc'
  file: contracts/token_sale/MarchandDeGlace.sol
  lines:
  - 255
  - 257
  has: _withdrawETH(_proxyAdmin(), address(this).balance);
  says: the ETH buyers paid goes to the admin
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1e6724a47b62ed89e1e74b119b127f593b53f3b8'
  is: '403862405424659828'
  says: the sale holds 0.40 ETH
  for:
  - whose
- id: "who-sends"
  source: "0xe5585c269b67dc918487fc6da9bb7598d4249edc"
  file: "contracts/token_sale/MarchandDeGlace.sol"
  lines: [274, 281]
  has: "_requireWhale(_signature, SIGNER);"
  says: "buyWhale is external: the buyer sends it with the pass"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1e6724a4, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A GEL token sale behind an upgradeable proxy (verified source, contract MarchandDeGlaceMock):
    buyWhale and buyDolphin accept only a pass whose ECDSA recovery equals the immutable SIGNER (no ERC-1271), so
    only the owner''s upgrade can replace that key. A signer that takes real code stops passes until then: a migration
    notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, impact liveness. Dormant: both rounds closed on
    2021-09-13; the owner (no code, 273 transactions) can reopen them. The SIGNER key has nonce 0 but is presumed
    live (it is the address recovered in the 2021 buyWhale call). The 0.40 ETH is buyers'' payments, withdrawable
    by the admin (operator). The refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyWhale/buyDolphin (MarchandDeGlace.sol:281,320) recover to immutable SIGNER (line 120), no setter; only the live EOA proxy owner can upgrade or reopen the closed pools"
  claims: "9785e5f819402c8ef3d6860110ba2a6d1f9c29a6a2d5e1ed4e7494d6f34627f4"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers send the key's signature and lose the purchase; SIGNER is immutable; only an owner upgrade changes it; they cannot make the key vouch"
  claims: "df9185255bc067142235a443505deed40ad05f2d65e31b4a39ff7826d3e437ea"
related: []
---

## What happens

This GEL token sale sells only to buyers holding a pass signed by one key fixed in its code. If its account takes real code, buyers lose the purchase and cannot make it vouch; only an owner upgrade replaces it. Both rounds closed in September 2021; the owner can reopen them.

## Evidence

- [buyWhale and buyDolphin](https://etherscan.io/address/0xe5585c269b67dc918487fc6da9bb7598d4249edc#code) require a pass that ECDSA recovers to SIGNER, an immutable set at deployment.
- [The proxy](https://etherscan.io/address/0x1e6724a47b62ed89e1e74b119b127f593b53f3b8#code) lets its owner, an account with no code, replace the sale's code.

## Reviewer notes

### Mechanism

buyWhale (MarchandDeGlace.sol line 281) and buyDolphin (line 320) call _requireWhale/_requireDolphin with SIGNER, an immutable (line 120) set in the constructor. SignatureFunctions.sol lines 13 and 28 compare ECDSA.recover of toEthSignedMessageHash(keccak256(isWhale, buyer)) with SIGNER; OpenZeppelin ECDSA.recover calls ecrecover (line 107) with all gas and has no ERC-1271 path. No function writes SIGNER, so only upgradeTo/upgradeToAndCall on the EIP-173 proxy (owner-only, owner slot 0xb531...6103 = 0xf953...19a2, an EOA with nonce 273) can change it. At the block the sale is not paused, both pools closed (poolTwoEndTime 1631547926, 2021-09-13); the owner can reopen them with setPhaseOne/TwoStart/EndTime or reset (mock). SIGNER 0x1af4...bdf9 has no code and nonce 0; it is the address recovered in the 2021 buyWhale call 0xba30776c (selector 0x41d3da87). The 0.40 ETH held came from buyers and withdrawETH sends it to the owner. Amended text: buyers send the key's signature and lose their purchase when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). The owner can upgrade the proxy: an update path, not a direct replacement of the key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: ECDSA.recover only calls ecrecover (ECDSA.sol line 107).
- Ruled out: a fixed gas amount: OpenZeppelin's ecrecover forwards all gas; the scanner found no constant.
- Ruled out: path closed for good: not paused, and the owner (no code, 273 transactions) can set new pool times.
- Ruled out: key unset or already a contract: SIGNER is 0x1af4...bdf9, with no code at the block.
- Ruled out: a direct path: no function sells GEL without the pass; withdrawLockedGEL (whales' locked GEL, lock-up ended 2022) needs no signature and is unaffected.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
