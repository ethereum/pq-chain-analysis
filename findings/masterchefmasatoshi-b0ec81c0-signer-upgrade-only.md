---
id: masterchefmasatoshi-b0ec81c0-signer-upgrade-only
format: 2
title: Wipe Buddyz allow-list mint stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the allow-list mint and can''t make it vouch.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0ec81c0f13613e4a7dfcbb80defbaab8e9df057'
  name: MasterchefMasatoshi
  label: 'Wipe Buddyz: WB Token'
  code: verified
  code_url: https://etherscan.io/address/0xb0ec81c0f13613e4a7dfcbb80defbaab8e9df057#code
  copies: 3
  family: '00e7c9c14d9e57f70fa80ae744808aa0'
  admin: '0xf539d02d849dffc969f315bbfd19f0bca9d31795'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Install a new signer through new delegate code before the signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb0ec81c0f13613e4a7dfcbb80defbaab8e9df057'
  file: contracts/MasterchefMasatoshi.sol
  line: 174
  has: return signerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: the recovered address must equal the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: allow
  source: '0xb0ec81c0f13613e4a7dfcbb80defbaab8e9df057'
  file: contracts/MasterchefMasatoshi.sol
  line: 145
  has: require(verifyAddressSigner(messageHash, signature), "f");
  says: mintAllowList requires the stored signer's signature before it mints
  for:
  - evidence-1
  - what
- id: bind
  source: '0xb0ec81c0f13613e4a7dfcbb80defbaab8e9df057'
  file: contracts/MasterchefMasatoshi.sol
  line: 144
  has: require(hashMessage(msg.sender, address(this)) == messageHash, "i");
  says: the signed message is the buyer's address and this contract
  for:
  - evidence-1
  - what
- id: lib
  source: '0xb0ec81c0f13613e4a7dfcbb80defbaab8e9df057'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with ecrecover only, with no ERC-1271 path
  for:
  - what
- id: ctor
  source: '0xb0ec81c0f13613e4a7dfcbb80defbaab8e9df057'
  file: contracts/MasterchefMasatoshi.sol
  line: 95
  has: signerAddress = _signerAddress;
  says: the constructor sets the signer
  for:
  - evidence-3
- id: setdel
  source: '0xb0ec81c0f13613e4a7dfcbb80defbaab8e9df057'
  file: contracts/MasterchefMasatoshi.sol
  lines:
  - 122
  - 124
  has: function setDaoDelegate(address _daoDelegate) external onlyOwner {
  says: the owner sets the delegate address
  for:
  - action
  - evidence-3
  - justification
- id: fallback
  source: '0xb0ec81c0f13613e4a7dfcbb80defbaab8e9df057'
  file: contracts/MasterchefMasatoshi.sol
  line: 198
  has: let result := delegatecall(gas(), sload(daoDelegate.slot), ptr, calldatasize(), 0, 0)
  says: the fallback runs the delegate's code with this contract's storage, so delegate code can write the signer
  for:
  - action
  - evidence-3
  - justification
- id: statusfn
  source: '0xb0ec81c0f13613e4a7dfcbb80defbaab8e9df057'
  file: contracts/MasterchefMasatoshi.sol
  lines:
  - 130
  - 136
  has: if (mintStatus == MintStatus.Public) {
  says: changeMintStatus (owner or the contract) refuses only Public to AllowList directly, so Public to Finished
    to AllowList reopens the phase
  for:
  - what
- id: signer
  storage: '0xb0ec81c0f13613e4a7dfcbb80defbaab8e9df057'
  slot: '0x10'
  is: '0x000000000000000000000000e9a347e4bfbe5a219f3497b1ca3ac8568a99ed6c'
  says: signerAddress is 0xe9a3...ed6c
  for:
  - action
  - what
- id: signercode
  code: '0xe9a347e4bfbe5a219f3497b1ca3ac8568a99ed6c'
  is: empty
  says: the signer's account has no code today
  for:
  - notes
- id: status
  call: '0xb0ec81c0f13613e4a7dfcbb80defbaab8e9df057'
  fn: mintStatus()(uint8)
  is: 2
  says: the mint phase is Public, so mintAllowList is closed at the block
  for:
  - what
- id: price
  call: '0xb0ec81c0f13613e4a7dfcbb80defbaab8e9df057'
  fn: allowListMintPrice()(uint256)
  is: 0
  says: the allow-list price is 0
  for:
  - what
- id: owner
  call: '0xb0ec81c0f13613e4a7dfcbb80defbaab8e9df057'
  fn: owner()(address)
  is: '0xf539d02d849dffc969f315bbfd19f0bca9d31795'
  says: the owner
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ownernonce
  nonce: '0xf539d02d849dffc969f315bbfd19f0bca9d31795'
  min: 475
  says: the owner is a live account that has sent 475 transactions
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0xf539d02d849dffc969f315bbfd19f0bca9d31795'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: delegate
  call: '0xb0ec81c0f13613e4a7dfcbb80defbaab8e9df057'
  fn: daoDelegate()(address)
  is: '0x082e44ad879e804a873b4b425d80bbca32e74415'
  says: slot 17, which the study's table read as an implementation, is the fallback's delegate
  for:
  - notes
- id: supply
  call: '0xb0ec81c0f13613e4a7dfcbb80defbaab8e9df057'
  fn: totalSupply()(uint256)
  is: 865
  says: 865 tokens minted
  for:
  - notes
- id: cap
  call: '0xb0ec81c0f13613e4a7dfcbb80defbaab8e9df057'
  fn: maxPossibleSupply()(uint256)
  is: 3000
  says: the cap is 3,000, not reached
  for:
  - notes
- id: paused
  call: '0xb0ec81c0f13613e4a7dfcbb80defbaab8e9df057'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: mint
  tx: '0x0c2e355319db0814d65886fcb7ec4bd2d56329d69660156db19bd5eb8a5880a4'
  to: '0xb0ec81c0f13613e4a7dfcbb80defbaab8e9df057'
  ok: true
  says: a mintAllowList call (selector 0xa9cbd06d) to this address succeeded
  for:
  - evidence-2
- id: "who-sends"
  source: "0xb0ec81c0f13613e4a7dfcbb80defbaab8e9df057"
  file: "contracts/MasterchefMasatoshi.sol"
  line: 144
  has: "require(hashMessage(msg.sender, address(this)) == messageHash, \"i\");"
  says: "mintAllowList acts for its sender: allowlisted buyers send it with the signature"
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
- who: r-b0ec81c0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signer-upgrade-only: only the constructor writes signerAddress; replacing it needs the
    owner to point setDaoDelegate at new code reached through the fallback''s delegatecall. The allow-list phase
    is closed, but the live owner can reopen it. INFORMATIONAL PQ-17; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintAllowList needs ecrecover to return the stored signer (MasterchefMasatoshi.sol:144-145,174), set only at :95; the live owner can swap code via setDaoDelegate (:122) and reopen the phase (:130-136)"
  claims: "cdfd945d4dd4bb25ff7dcd90d2178221f5e5d2a49e280d572e68ee6a686fb059"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Allow-list free mint needs a constructor-set signer; only the owner's delegate swap (code change) replaces it; phase closed, owner reopens; only a mint is lost"
  claims: "1f40a18651544d60a9cec63209b6e2a41a33269014892c6b2f5d1fc308e5a01d"
related: []
---

## What happens

This NFT contract lets a buyer mint at the allow-list price, 0, when one stored key signs the buyer's address. If that key's account takes real code, its signatures stop counting. Allowlisted buyers cannot make it vouch. At the block the allow-list phase is closed; the owner can reopen it.

## Evidence

- [mintAllowList](https://etherscan.io/address/0xb0ec81c0f13613e4a7dfcbb80defbaab8e9df057#code) mints only if the ECDSA signer of the buyer's address is the stored signer.
- A [real allow-list mint](https://etherscan.io/tx/0x0c2e355319db0814d65886fcb7ec4bd2d56329d69660156db19bd5eb8a5880a4) succeeded at this address.
- The signer is set at deployment; the [owner](https://etherscan.io/address/0xf539d02d849dffc969f315bbfd19f0bca9d31795) can rewrite it by pointing the contract's delegate at new code.

## Reviewer notes

### Mechanism

mintAllowList (lines 138-147) needs mintStatus AllowList and not paused, requires messageHash = keccak256(msg.sender, this), and verifyAddressSigner (line 173-175) compares signerAddress (slot 16, 0xe9a3...ed6c, an account without code) with OpenZeppelin ECDSA.recover of the EIP-191 hash; recover reverts when ecrecover returns zero, which is what EIP-8151 gives for a signer with real code. No ERC-1271 path. signerAddress is written only in the constructor (line 95); the contract has no setter for it. setDaoDelegate (onlyOwner, line 122) sets the address the fallback (lines 194-205) delegatecalls with this contract's storage, so the owner can replace the signer by pointing the delegate at code that writes slot 16 and calling it: a code change, not a setter. The current delegate 0x082e...4415 exposes DAO voting functions; none of its resolved selectors names a signer. State at block 26,438,999: mintStatus 2 (Public), paused false, totalSupply 865 of 3,000, allowListMintPrice 0, owner 0xf539...1795 is an account without code with nonce 475. changeMintStatus (onlyContractOrOwner, lines 130-136) refuses Public -> AllowList directly but allows Public -> Finished -> AllowList, so the owner can reopen the allow-list phase. Amended text: allowlisted buyers need the key's signature and lose the allow-list mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: wrong code: the study's table read slot 17 as an implementation; slot 17 is daoDelegate (call daoDelegate() returns 0x082e...4415), reached only by the fallback for selectors this contract lacks; mintAllowList runs in this contract's own verified code.
- Ruled out: a function that replaces the signer: none in the verified source (only the constructor writes signerAddress), so the root issue is the upgrade-only one, not rotation by a function.
- Ruled out: path closed for good: the allow-list phase is closed (mintStatus 2) but the live owner can reopen it through Finished, and the cap is not reached (865 of 3,000).
- Ruled out: a direct path: buyers can mint by mintPublic at 0.01 ETH while the phase is Public, but nothing grants the free allow-list mint without the signer's signature.
- Ruled out: breaks by itself: ECDSA.recover calls ecrecover with all gas (no fixed amount), and the scan lists no replays for this code.
- Ruled out: a signature another party already holds and acted on: the signature is checked in the same call that mints, so it is a notice, not a rated finding.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
