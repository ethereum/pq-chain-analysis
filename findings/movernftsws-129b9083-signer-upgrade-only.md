---
id: movernftsws-129b9083-signer-upgrade-only
format: 2
title: NFT claims stop if the custodian key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x129b9083a9f02aed65e31644a8103d5aa2c73701'
  name: MoverNFTSWS
  code: verified
  code_url: https://etherscan.io/address/0xc649a0442073d993a1b629449d18c57cd6827534#code
  proxy_of: '0xc649a0442073d993a1b629449d18c57cd6827534'
  copies: 2
  family: 4559d6ed8c647abeab1688d3da8dddaf
  upgradeable: 'yes'
  admin: '0x9d2efa062ab5b3cef05ec569fa5f6d8044c03466'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the proxy to code that can replace the custodian key before that key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xc649a0442073d993a1b629449d18c57cd6827534'
  file: MoverNFTSWS.sol
  line: 2388
  has: address signer = recoverSigner(message, sig);
  says: the claim recovers the signer of the prefixed receiver hash
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xc649a0442073d993a1b629449d18c57cd6827534'
  file: MoverNFTSWS.sol
  line: 2440
  has: return ecrecover(message, v, r, s);
  says: recoverSigner uses the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xc649a0442073d993a1b629449d18c57cd6827534'
  file: MoverNFTSWS.sol
  line: 2389
  has: require(signer == _custodian, "wrong signature");
  says: the recovered address must equal the stored custodian
  for:
  - evidence-1
  - justification
  - what
- id: set
  source: '0xc649a0442073d993a1b629449d18c57cd6827534'
  file: MoverNFTSWS.sol
  line: 2262
  has: _custodian = custodian;
  says: initialize writes the custodian, the one write of it in the source
  for:
  - action
  - evidence-2
  - justification
  - what
- id: decl
  source: '0xc649a0442073d993a1b629449d18c57cd6827534'
  file: MoverNFTSWS.sol
  line: 2373
  has: address private _custodian;
  says: the custodian is a private variable with no getter or setter
  for:
  - evidence-2
- id: init
  call: '0x129b9083a9f02aed65e31644a8103d5aa2c73701'
  fn: initialize(string,string,string,address,uint256)()
  args:
  - a
  - b
  - c
  - '0x0000000000000000000000000000000000000001'
  - 1
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot run again to set a new custodian
  for:
  - action
  - evidence-2
  - justification
  - what
- id: custodian
  storage: '0x129b9083a9f02aed65e31644a8103d5aa2c73701'
  slot: '0x1f5'
  is: '0x0000000000000000000000004c18d1af4261dbb9e497e3dd883024e5eb51272b'
  says: the stored custodian key, read in slot 501
  for:
  - what
- id: custcode
  code: '0x4c18d1af4261dbb9e497e3dd883024e5eb51272b'
  is: empty
  says: the custodian account has no code at the block
  for:
  - notes
- id: claimed
  call: '0x129b9083a9f02aed65e31644a8103d5aa2c73701'
  fn: _totalClaimed()(uint256)
  is: 7
  says: 7 claims have been made
  for:
  - what
- id: limit
  call: '0x129b9083a9f02aed65e31644a8103d5aa2c73701'
  fn: _claimLimit()(uint256)
  is: 445
  says: the claim limit is 445
  for:
  - what
- id: paused
  call: '0x129b9083a9f02aed65e31644a8103d5aa2c73701'
  fn: paused()(bool)
  is: false
  says: minting and transfers are not paused
  for:
  - what
- id: open
  call: '0x129b9083a9f02aed65e31644a8103d5aa2c73701'
  fn: claimNFT(bytes)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  from: '0x0000000000000000000000000000000000000abc'
  reverts_with: wrong signature
  says: a fresh claimer passes every guard and stops at the signature check
  for:
  - what
- id: padmin
  call: '0x9d2efa062ab5b3cef05ec569fa5f6d8044c03466'
  fn: getProxyAdmin(address)(address)
  args:
  - '0x129b9083a9f02aed65e31644a8103d5aa2c73701'
  is: '0x9d2efa062ab5b3cef05ec569fa5f6d8044c03466'
  says: this ProxyAdmin is the admin of the proxy
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x9d2efa062ab5b3cef05ec569fa5f6d8044c03466'
  fn: owner()(address)
  is: '0xb754601d2c8c1389e6633b1449b84cce57788566'
  says: the ProxyAdmin's owner, which can upgrade the proxy
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  selector: '0x9d2efa062ab5b3cef05ec569fa5f6d8044c03466'
  fn: upgrade(address,address)
  says: the ProxyAdmin has upgrade(address,address), which its owner calls to swap the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: minter
  call: '0x129b9083a9f02aed65e31644a8103d5aa2c73701'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 0
  is: '0xb754601d2c8c1389e6633b1449b84cce57788566'
  says: the minter role holder can mint without a claim signature
  for:
  - notes
- id: upg-owner
  call: '0x9d2efa062ab5b3cef05ec569fa5f6d8044c03466'
  data: '0x99a88ec4000000000000000000000000129b9083a9f02aed65e31644a8103d5aa2c73701000000000000000000000000c649a0442073d993a1b629449d18c57cd6827534'
  from: '0xb754601d2c8c1389e6633b1449b84cce57788566'
  is: 0x
  says: an upgrade of this proxy sent by the ProxyAdmin owner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upg-other
  call: '0x9d2efa062ab5b3cef05ec569fa5f6d8044c03466'
  data: '0x99a88ec4000000000000000000000000129b9083a9f02aed65e31644a8103d5aa2c73701000000000000000000000000c649a0442073d993a1b629449d18c57cd6827534'
  from: '0x0000000000000000000000000000000000000abc'
  reverts_with: 'Ownable: caller is not the owner'
  says: an upgrade sent by anyone else reverts
  for:
  - action
  - evidence-2
  - justification
- id: "who-sends"
  source: "0xc649a0442073d993a1b629449d18c57cd6827534"
  file: "MoverNFTSWS.sol"
  line: 2380
  has: "claimNFTToAddress(msg.sender, sig);"
  says: "claimNFT acts for its sender: claimants send it with the signature"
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-129b9083, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Sweet & Sour NFT proxy (MoverNFTSWS): claims mint only with an ECDSA signature of one custodian
    key, written only by initialize, which cannot run again; only an upgrade by the ProxyAdmin owner (a live EOA)
    can replace it. Moved by the author from rotate-signer-before-migrating to signer-upgrade-only; migration notice,
    PQ-17, INFORMATIONAL; claims open at the block (7 of 445 used, not paused). Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimNFTToAddress requires ecrecover == _custodian (MoverNFTSWS.sol:2389), written only in initialize (2262), which reverts; live: 7/445 claimed, unpaused, fresh claim hits signature check"
  claims: "bc17241f2d881ff6c5d938d691d1881e3d1d7c9b8c7ab401e8c2f12bfcd291bf"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold; claims are free NFT mints, the proxy holds $0, the live ProxyAdmin owner can upgrade the custodian; claimants cannot make it vouch: third-party holds."
  claims: "08706f663c99cc51b11a245e2d8d41ee411c5b6bcf62ab3abdb63d58232958b7"
related: []
---

## What happens

This NFT mints a token to whoever brings a claim signed by one stored custodian key; 7 of 445 claims are used and claims are open. If that key's account takes real code, claims fail until the proxy is upgraded. Claimants cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [claimNFTToAddress](https://etherscan.io/address/0xc649a0442073d993a1b629449d18c57cd6827534#code) recovers the claim signature with ecrecover and requires the stored custodian.
- [initialize](https://etherscan.io/address/0xc649a0442073d993a1b629449d18c57cd6827534#code) sets the custodian and cannot run again; no other line writes it, and the proxy admin can upgrade.

## Reviewer notes

### Mechanism

claimNFT and claimNFTToAddress (lines 2379-2396) require that the receiver has not claimed and that _totalClaimed < _claimLimit, then recover a signature over the prefixed receiver hash with ecrecover (lines 2424-2441) and require it to equal _custodian (line 2389), then mint. _custodian is private (line 2373) and is written only in initialize (line 2262); the contract is initialized, so initialize reverts. A new custodian therefore needs an implementation upgrade through the ProxyAdmin 0x9d2e...3466, whose owner is the EOA 0xb754...8566. The stored custodian (slot 501, the slot the code reads) is 0x4c18...272b, an EOA with nonce 1102. Transfers and minting are not paused (_beforeTokenTransfer checks paused, which is false). Amended text: claimants need the key's signature and lose the claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a rated issue: no fixed gas on the recovery (Solidity ecrecover forwards all gas), and a claim signature is checked in the same call that mints, with nobody acting on it before, so it is a notice, not a voided signature.
- Ruled out: an ERC-1271 path for a custodian with real code: claimNFTToAddress has none (lines 2383-2396).
- Ruled out: a closed path: paused is false and 7 of 445 claims are used, and a fresh caller reaches the signature check (the call reverts with wrong signature).
- Ruled out: a setter for the custodian: _custodian appears only at lines 2262, 2373 and 2389; initialize reverts as already initialized.
- Ruled out: a second path: the MINTER_ROLE holder 0xb754...8566 can mint directly with mint(), so the team can still hand out tokens without the custodian; claims by users still stop.
- Ruled out: the custodian having real code today: its code is empty at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
