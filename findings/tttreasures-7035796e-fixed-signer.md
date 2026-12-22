---
id: tttreasures-7035796e-fixed-signer
format: 2
title: Whitelist minting stops for buyers if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the key is fixed, so a new deployment is needed
  to replace it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7035796ed535e1d338bbe1c75f9a75b2997d9a51'
  name: ttTreasures
  code: verified
  code_url: https://etherscan.io/address/0x7035796ed535e1d338bbe1c75f9a75b2997d9a51#code
  copies: 1
  upgradeable: 'no'
  admin: '0x57dac90c84da6437e8a3588ae1bf29d7198f7ca5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new contract with a new signer before the whitelist signer's account takes real code.
evidence_level: source
checks:
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless its own code vouched earlier; an EIP-7702
    delegation still recovers
  for:
  - justification
  - what
- id: signer-decl
  source: '0x7035796ed535e1d338bbe1c75f9a75b2997d9a51'
  file: ttTreasures.sol
  line: 1366
  has: address public signer;
  says: the contract stores a signer address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-ctor
  source: '0x7035796ed535e1d338bbe1c75f9a75b2997d9a51'
  file: ttTreasures.sol
  lines:
  - 1400
  - 1413
  has: signer = _signer;
  says: the constructor sets signer once from its argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: check-sig
  source: '0x7035796ed535e1d338bbe1c75f9a75b2997d9a51'
  file: ttTreasures.sol
  lines:
  - 1462
  - 1463
  has: signer == keccak256(abi.encodePacked(address(this), _addr, _wl_max, stage)).recover(_signature);
  says: checkSig compares the ECDSA recovery with the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint-public
  source: '0x7035796ed535e1d338bbe1c75f9a75b2997d9a51'
  file: ttTreasures.sol
  line: 1430
  has: function mint(uint8 _mint_num, uint8 _wl_max, bytes memory _signature) public payable {
  says: mint is public and payable, so a buyer sends the call
  for:
  - evidence-2
  - what
- id: mint-wl
  source: '0x7035796ed535e1d338bbe1c75f9a75b2997d9a51'
  file: ttTreasures.sol
  lines:
  - 1441
  - 1443
  has: require(checkSig(msg.sender, _wl_max, _signature), "Invalid _signature");
  says: the whitelist check runs on msg.sender, the buyer who sends the mint call
  for:
  - evidence-2
  - what
- id: mint-public-branch
  source: '0x7035796ed535e1d338bbe1c75f9a75b2997d9a51'
  file: ttTreasures.sol
  lines:
  - 1445
  - 1446
  has: require(_mint_num + mintCount[stage-prevMintCountOffset][msg.sender] <= stageSettings[stage].addrLimit, "Exceed
    address mint limit");
  says: the branch without a signature is capped by the stage address limit, not the signer
  for:
  - evidence-2
- id: buyer-mint
  call: '0x7035796ed535e1d338bbe1c75f9a75b2997d9a51'
  fn: mint(uint8,uint8,bytes)
  args:
  - 1
  - 1
  - '0x00'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0x7035796ed535e1d338bbe1c75f9a75b2997d9a51':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000f': '0x0000000000000000000000007b4e7c5aca0316e05f138630b21dc5487ea0db00'
        '0x10a81eed9d63d16face5e76357905348e6253d3394086026bb2bf2145d7cc249': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature length'
  says: with the pause and price cleared, a call to mint from an account other than the signer reaches checkSig
  for:
  - what
- id: ecdsa-zero
  source: '0x7035796ed535e1d338bbe1c75f9a75b2997d9a51'
  file: ttTreasures.sol
  lines:
  - 1273
  - 1275
  has: if (signer == address(0)) {
  says: OpenZeppelin's ECDSA treats an empty ecrecover result as an invalid signature
  for:
  - justification
  - what
- id: ecdsa-revert
  source: '0x7035796ed535e1d338bbe1c75f9a75b2997d9a51'
  file: ttTreasures.sol
  line: 1131
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on that error instead of returning an address
  for:
  - justification
  - what
- id: signer
  call: '0x7035796ed535e1d338bbe1c75f9a75b2997d9a51'
  fn: signer()(address)
  is: '0x7b4e7c5aca0316e05f138630b21dc5487ea0db00'
  says: the signer the contract trusts at the block
  for:
  - notes
- id: signer-code
  code: '0x7b4e7c5aca0316e05f138630b21dc5487ea0db00'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-3
- id: signer-nonce
  nonce: '0x7b4e7c5aca0316e05f138630b21dc5487ea0db00'
  is: 0
  says: the signer account has sent no transaction at the block
  for:
  - notes
- id: paused
  call: '0x7035796ed535e1d338bbe1c75f9a75b2997d9a51'
  fn: paused()(bool)
  is: true
  says: the sale is paused at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x7035796ed535e1d338bbe1c75f9a75b2997d9a51'
  fn: owner()(address)
  is: '0x57dac90c84da6437e8a3588ae1bf29d7198f7ca5'
  says: the owner at the block
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x57dac90c84da6437e8a3588ae1bf29d7198f7ca5'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x57dac90c84da6437e8a3588ae1bf29d7198f7ca5'
  is: 11
  says: the owner has sent transactions, so it is live
  for:
  - evidence-3
  - what
- id: pause-fn
  source: '0x7035796ed535e1d338bbe1c75f9a75b2997d9a51'
  file: ttTreasures.sol
  line: 1557
  has: function pause(bool _state) public onlyOwner {
  says: the owner can pause and unpause the sale
  for:
  - evidence-3
  - what
- id: stage
  call: '0x7035796ed535e1d338bbe1c75f9a75b2997d9a51'
  fn: stage()(uint8)
  is: 2
  says: the sale is in stage 2 at the block
  for:
  - notes
- id: supply
  call: '0x7035796ed535e1d338bbe1c75f9a75b2997d9a51'
  fn: totalSupply()(uint256)
  is: 369
  says: 369 tokens are minted at the block
  for:
  - notes
- id: stage2
  call: '0x7035796ed535e1d338bbe1c75f9a75b2997d9a51'
  fn: stageSettings(uint8)(uint256,uint256,uint256,uint8)
  args:
  - 2
  is:
  - 100000000000000000
  - 888
  - 2
  - 0
  says: stage 2 allows 888 tokens and 2 per address without a signature
  for:
  - evidence-2
- id: mint-disabled
  call: '0x7035796ed535e1d338bbe1c75f9a75b2997d9a51'
  fn: mintDisabled()(bool)
  is: false
  says: minting is not disabled at the block
  for:
  - notes
- id: no-1271
  selector: '0x7035796ed535e1d338bbe1c75f9a75b2997d9a51'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - notes
- id: impl-slot
  storage: '0x7035796ed535e1d338bbe1c75f9a75b2997d9a51'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x7035796ed535e1d338bbe1c75f9a75b2997d9a51'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - action
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7035796e, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-194, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: ttTreasures (verified, not a proxy): mint runs checkSig on msg.sender when a signature is sent;
    checkSig recovers the ECDSA signer and requires signer == the stored signer, set only in the constructor (no
    setter, no proxy or upgrade path). The signer 0x7b4e7C5aCa0316e05F138630b21Dc5487ea0db00 has no code at the
    block and nonce 0. Buyers send the mint call, so the signer cannot vouch: PQ-17 INFORMATIONAL migration notice,
    impact liveness, unfixed no-vouch under the lead''s interim on #209. At the block the sale is paused (stage
    2, 369 of 888 minted) and the live owner (nonce 11) can unpause; the unsigned branch is capped at two per address
    in stage 2. Fix: deploy a new contract with a new signer before the signer''s account takes real code. Refuter
    r-7035796e agreed; no correction.'
- who: "reader-194"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 card holds: whitelist mint compares ECDSA recovery of msg.sender with the constructor-set signer; buyer sends the call so no-vouch holds; signer has no code; paused, owner can unpause."
  claims: "f1c3c2a743240a80bad3ea6aee640986de7e2920f00cd1a82e4f29ed5261cef3"
- who: "skylenet:T-01a299c0-032d-778d-9797-c9c90956a155, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Buyers submit the whitelist signature and lose the mint; the signer does not lose, so third-party holds under the lead's clarification on #4368 and PQ-17's owner rulings (#3442, #3437). All checks re-run at the block."
  claims: "44f6eee5c6cbd5df81bd647b196da384a26035316ff60c10326678e5a34e02cc"
related: []
---

## What happens

ttTreasures sells NFTs; whitelist mints need a fixed signer's signature. If the signer's account takes real code, whitelist mints revert: buyers lose the mint, the signer does not lose; EIP-7702 works. The sale is paused; the owner can unpause it; buyers send the call, so the signer cannot vouch.

## Evidence

- The [verified source](https://etherscan.io/address/0x7035796ed535e1d338bbe1c75f9a75b2997d9a51#code) compares the ECDSA recovery with signer in checkSig; the constructor sets signer once.
- [mint](https://etherscan.io/address/0x7035796ed535e1d338bbe1c75f9a75b2997d9a51#code) runs checkSig on msg.sender when a signature is sent; its other branch needs no signature and is capped at two per address in stage 2.
- [The signer](https://etherscan.io/address/0x7b4e7c5aca0316e05f138630b21dc5487ea0db00) has no code at the block; the sale is paused, and its owner can unpause it.

## Reviewer notes

### Mechanism

ttTreasures is a verified ERC-721 sale, not a proxy and with no upgrade function. checkSig (lines 1462-1463) hashes address(this), _addr, _wl_max and stage with keccak256 and compares the ECDSA recovery with signer; _addr (msg.sender in mint) is hashed, not compared. signer is declared at line 1366 and assigned only in the constructor (line 1413); no function writes it. mint (lines 1430-1459) is public payable: when _signature.length > 0 it calls checkSig(msg.sender, _wl_max, _signature) (line 1442), so the buyer sends the call that runs the check. The branch without a signature (lines 1444-1446) is capped by stageSettings[stage].addrLimit, 2 in stage 2. Under EIP-8151 an ecrecover whose recovered account has real code returns empty output; OpenZeppelin's ECDSA turns that into RecoverError.InvalidSignature (lines 1273-1275) and recover reverts with "ECDSA: invalid signature" (line 1131), so whitelist mints revert. The signer 0x7b4e7c5aca0316e05f138630b21dc5487ea0db00 has no code and nonce 0 at the block; the owner 0x57dac90c84da6437e8a3588ae1bf29d7198f7ca5 has nonce 11 and can unpause through pause(bool) (line 1557). At the block the sale is paused, stage is 2, totalSupply is 369 of 888, and mintDisabled is false, so the whitelist path can reopen.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an entry-by-own-signature reading: the recovery is compared with the stored signer, not with _addr, which is only hashed.
- Ruled out: an ERC-1271 path for the signer: the runtime code has no isValidSignature selector (0x1626ba7e), and checkSig uses only ECDSA.recover.
- Ruled out: a function that replaces the signer: signer is written only in the constructor (line 1413), and no upgradeTo selector exists.
- Ruled out: the signer already being a contract: its account has no code at the block and nonce 0.
- Ruled out: a closed path: paused at the block, but the owner is live (nonce 11) and pause(bool) is onlyOwner; stage 2 allows 888 with 369 minted, mintDisabled is false.
- Ruled out: an empty answer taken as a match: OpenZeppelin's recover reverts when ecrecover returns zero (lines 1273-1275, 1131).
- Ruled out: a rated issue beside the notice: ecrecover gets all remaining gas (no fixed amount), and the dossier holds no replay.
- Ruled out: a signature another party already acted on: the whitelist signature is checked in the same mint call that mints the token.
- Ruled out: a direct path that keeps the whitelist mint: the unsigned branch is capped by addrLimit (2 per address in stage 2) and does not use the signer.
- Ruled out: a vouch in the buyer's call: the buyer sends mint, not the signer, so the signer's code has not run in that call; buyers lose the mint and the signer does not lose; unfixed: third-party (#3442, #3437; #4368).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
