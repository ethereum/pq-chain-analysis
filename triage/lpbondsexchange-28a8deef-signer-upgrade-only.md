---
id: lpbondsexchange-28a8deef-signer-upgrade-only
format: 2
title: LP bonds exchange stops if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: "Bondholders lose the exchange if the key takes real code; they still unlock their positions without a signature."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28a8deef322128f275a9be845643ba4b46189cc7'
  name: LPBondsExchange
  project: energi-core
  code: verified
  code_url: https://etherscan.io/address/0xa39bb7ed92fe7a6d36351eae6dce4cb754913460#code
  proxy_of: '0xa39bb7ed92fe7a6d36351eae6dce4cb754913460'
  copies: 2
  family: f0a122f726471377f05b86db19b22703
  upgradeable: 'yes'
  admin: '0x93e6d373d05e5b4d43b10774c6ebe66b1fb55481'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Upgrade the implementation with a way to replace the signer before the signer's account moves to real code.
evidence_level: source
checks:
- id: exch
  source: '0xa39bb7ed92fe7a6d36351eae6dce4cb754913460'
  file: contracts/tokenization/LPBondsExchange.sol
  lines:
  - 86
  - 91
  has: IERC721(_collection).transferFrom(_msgSender(), multiSig, tokenIds[i]);
  says: the caller's NFTs move to the multisig and tokens are minted to the caller
  for:
  - what
- id: ecdsa
  source: '0xa39bb7ed92fe7a6d36351eae6dce4cb754913460'
  file: contracts/tokenization/LPBondsExchange.sol
  line: 128
  has: address recoveredSigner = ECDSA.recover(ethSignedMessageHash, _signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xa39bb7ed92fe7a6d36351eae6dce4cb754913460'
  file: contracts/tokenization/LPBondsExchange.sol
  line: 130
  has: 'require(recoveredSigner == signer, "LPBondsExchange: Invalid signature");'
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: init-line
  source: '0xa39bb7ed92fe7a6d36351eae6dce4cb754913460'
  file: contracts/tokenization/LPBondsExchange.sol
  line: 64
  has: signer = signer_;
  says: the signer is set in initialize
  for:
  - evidence-2
  - what
- id: init-done
  call: '0x28a8deef322128f275a9be845643ba4b46189cc7'
  fn: initialize(address,address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot be called again on this proxy
  for:
  - evidence-2
  - what
- id: no-setsigner
  selector: '0xa39bb7ed92fe7a6d36351eae6dce4cb754913460'
  fn: setSigner(address)
  absent: true
  says: the implementation has no setSigner
  for:
  - evidence-2
  - what
- id: no-updatesigner
  selector: '0xa39bb7ed92fe7a6d36351eae6dce4cb754913460'
  fn: updateSigner(address)
  absent: true
  says: the implementation has no updateSigner
  for:
  - evidence-2
  - what
- id: signer
  call: '0x28a8deef322128f275a9be845643ba4b46189cc7'
  fn: signer()(address)
  is: '0x300b46f9dd871d2aca4f36a833f02274b3989912'
  says: the stored signer at the block
  for:
  - what
- id: signer-eoa
  code: '0x300b46f9dd871d2aca4f36a833f02274b3989912'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: admin
  storage: '0x28a8deef322128f275a9be845643ba4b46189cc7'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000093e6d373d05e5b4d43b10774c6ebe66b1fb55481'
  says: the proxy admin is the ProxyAdmin 0x93e6...
  for:
  - evidence-3
- id: upgrade
  source: '0x28a8deef322128f275a9be845643ba4b46189cc7'
  file: '@openzeppelin/contracts/proxy/transparent/ProxyAdmin.sol'
  lines:
  - 38
  - 43
  has: function upgradeAndCall(
  says: the ProxyAdmin's owner can install a new implementation on the proxy
  for:
  - action
  - evidence-3
  - justification
  - what
- id: padmin-owner
  call: '0x93e6d373d05e5b4d43b10774c6ebe66b1fb55481'
  fn: owner()(address)
  is: '0x60ce6f9071462af38ad20aa22d9934a528d97ec5'
  says: the ProxyAdmin is owned by 0x60ce...
  for:
  - action
  - evidence-3
  - justification
- id: safe
  call: '0x60ce6f9071462af38ad20aa22d9934a528d97ec5'
  fn: getThreshold()(uint256)
  is: 3
  says: that owner is a Safe that needs three owner signatures
  for:
  - action
  - evidence-3
- id: team
  source: '0x28a8deef322128f275a9be845643ba4b46189cc7'
  file: contracts/proxy/LPBondsExchangeProxy.sol
  line: 1
  has: // Copyright 2025 Energi Core
  says: the proxy's source is copyright Energi Core
  for:
  - notes
  - project
- id: "who-sends"
  source: "0xa39bb7ed92fe7a6d36351eae6dce4cb754913460"
  file: "contracts/tokenization/LPBondsExchange.sol"
  line: 87
  has: "IERC721(_collection).transferFrom(_msgSender(), multiSig, tokenIds[i]);"
  says: "exchange acts for its sender: bondholders send it with the signature"
  for:
  - what
  - justification
  - notes
- id: config-active
  call: "0x28a8deef322128f275a9be845643ba4b46189cc7"
  fn: "configs(address)(address,address,bool)"
  args:
  - "0x36d8a38d87a2a761223e419bb4d53ca456c9aa1e"
  is:
  - "0x36d8a38d87a2a761223e419bb4d53ca456c9aa1e"
  - "0xa9a4e41f3ff60355cb49dbf9202bf18df365480b"
  - true
  says: "the exchange is switched on for the wETH-GMI LP Bond L1 collection"
  for:
  - what
  - notes
- id: bond-locker
  call: "0x36d8a38d87a2a761223e419bb4d53ca456c9aa1e"
  fn: "liquidityBondLocker()(address)"
  is: "0xa656327cafd497f98f8744a0cea3a17e0a7df4df"
  says: "that collection's locker holds the bonds' positions"
  for:
  - justification
  - notes
- id: unlock-owner
  source: "0x314b600280591d72d6070c5a5793b587fd7f5bfc"
  file: "contracts/LiquidityBondLockerV3.sol"
  lines:
  - 312
  - 316
  has: "require(lpBond.ownerOf(_lpBondTokenId) == _msgSender(), \"LiquidityBondLocker: Not owner\");"
  says: "a bond's holder unlocks its position by a direct call"
  for:
  - justification
  - notes
- id: unlock-pays
  source: "0x314b600280591d72d6070c5a5793b587fd7f5bfc"
  file: "contracts/LiquidityBondLockerV3.sol"
  line: 344
  has: "uniswapPositionManager.transferFrom(address(this), _msgSender(), uniswapV3PositionId);"
  says: "the locker then hands the holder the Uniswap position, with no signature"
  for:
  - justification
  - notes
- id: locker-open
  call: "0xa656327cafd497f98f8744a0cea3a17e0a7df4df"
  fn: "paused()(bool)"
  is: false
  says: "the locker is not paused at the block"
  for:
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-28a8deef, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: LP bonds exchange stops if its signer''s account takes real code. LPBondsExchange swaps users''
    LP bond NFTs for new tokens when the one stored signer signs the exchange. If the signer''s account takes real
    code, every exchange fails; an EIP-7702 delegation keeps working. The contract has no setter for the signer;
    only an upgrade replaces it. Upgrade the implementation with a way to replace the signer before the signer''s
    account moves to real code. INFORMATIONAL PQ-17 (confirmed), moved from the old entry. Refuter agree. Reader
    (overnight rule): whose set to null (no check shows whose money it is).'
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: line 1 of contracts/proxy/LPBondsExchangeProxy.sol in the verified source reads \"// Copyright 2025 Energi Core"
  claims: "0212ee9abba89c3686a72df4936290b610f6407cf8ac5307821c900c97fc9693"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: energi-core: LPBondsExchangeProxy.sol:1 reads \"// Copyright 2025 Energi Core\"; all 14 checks and the header facts hold on the node"
  claims: "5d6b91528500eeef9a8aafd3334f5ffb0c3bf01cce865b6ce644858b10fbe01f"
related: []
---

## What happens

LPBondsExchange swaps users' LP bond NFTs for new tokens when the one stored signer signs the exchange. If the signer's account takes real code, every exchange fails. Bondholders cannot make it vouch. The contract has no setter for the signer; only an upgrade replaces it.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xa39bb7ed92fe7a6d36351eae6dce4cb754913460#code) recovers the signer with ECDSA and requires it to equal the stored signer.
- The signer is set once in [initialize](https://etherscan.io/address/0xa39bb7ed92fe7a6d36351eae6dce4cb754913460#code), which now reverts as already initialized; no setter exists.
- The proxy's [ProxyAdmin](https://etherscan.io/address/0x93e6d373d05e5b4d43b10774c6ebe66b1fb55481#code) is owned by a 3-signature Safe that can upgrade the implementation.

## Reviewer notes

### Mechanism

exchange (LPBondsExchange.sol, lines 71-94) calls _verifySignature, which hashes the base position, both amounts, the contract, the nonce and the caller, recovers the signer with ECDSA.recover (line 128) and requires it to equal the stored signer (line 130). signer is written only in initialize (line 64); initialize is an initializer and the proxy is already initialized (storage slot 0 is 1; a call reverts). setBondConfig, the function the earlier note named, writes only the config mapping (lines 96-100). The proxy is a TransparentUpgradeableProxy whose admin is a ProxyAdmin owned by a Safe (3 signatures needed); its upgradeAndCall installs a new implementation. The signer is an account with no code and no transactions sent at the block. The recoveries in the study's table (8 calls up to block 24,406,274) all returned this signer; the contract's nonce is 8. Amended text: bondholders need the key's signature and lose the exchange when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature (lines 118-131) calls ECDSA.recover only.
- Ruled out: a function that replaces the signer: the earlier note named setBondConfig, which writes only the config mapping; the source has no other writer, and selectors of setSigner and updateSigner are absent from the implementation.
- Ruled out: a direct call that does the same as the signed exchange: exchange needs the signature on every call.
- Ruled out: a fault that fails with nobody migrating (gas, fixed amounts): the source has none.
- Ruled out: money behind the signature: a bond keeps its Uniswap position in the locker 0xa656327c. Its holder takes that back with unlockPosition once the lock ends (LiquidityBondLockerV3.sol 312-349), with no signature. The exchange is only another offer: LP tokens for the bond. 24 collections are switched on.
- Ruled out: the other address running this code (a second proxy of the same family) was not read; this card is about this proxy only.
- Team: line 1 of contracts/proxy/LPBondsExchangeProxy.sol in the verified source reads "// Copyright 2025 Energi Core".

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: census reading: configs are active, and holders have a way out without the signature.
