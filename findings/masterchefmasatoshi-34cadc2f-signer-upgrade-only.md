---
id: masterchefmasatoshi-34cadc2f-signer-upgrade-only
format: 2
title: NFT allowlist mint stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x34cadc2ff14d57d6c3f806b5d798c6a27642af2e'
  name: MasterchefMasatoshi
  code: verified
  code_url: https://etherscan.io/address/0x34cadc2ff14d57d6c3f806b5d798c6a27642af2e#code
  copies: 4
  family: 8f6a7a0e38f56a008fcf35ca29af4af7
  admin: '0x9a88d47ebb4038e9d8479a9535fcca0d3f8ba73b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 58
impact: liveness
unfixed: third-party
action: Install delegate code that sets a new allowlist signer before reopening the allowlist mint with a signer
  that has real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x34cadc2ff14d57d6c3f806b5d798c6a27642af2e'
  file: contracts/MasterchefMasatoshi.sol
  line: 181
  has: return signerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: the stored signer is compared with the address ECDSA recovers
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x34cadc2ff14d57d6c3f806b5d798c6a27642af2e'
  file: contracts/MasterchefMasatoshi.sol
  line: 146
  has: require(verifyAddressSigner(messageHash, signature), "f");
  says: mintAllowList requires the signer's signature
  for:
  - evidence-1
  - what
- id: cap
  source: '0x34cadc2ff14d57d6c3f806b5d798c6a27642af2e'
  file: contracts/MasterchefMasatoshi.sol
  line: 144
  has: require(totalSupply() + amount <= maxPossibleSupply, "m");
  says: the allowlist mint cannot exceed the supply cap
  for:
  - what
- id: supply
  call: '0x34cadc2ff14d57d6c3f806b5d798c6a27642af2e'
  fn: totalSupply()(uint256)
  is: 6969
  says: 6,969 tokens are minted
  for:
  - justification
  - what
- id: cap-value
  call: '0x34cadc2ff14d57d6c3f806b5d798c6a27642af2e'
  fn: maxPossibleSupply()(uint256)
  is: 6969
  says: the cap is 6,969, so it is reached
  for:
  - justification
  - what
- id: status
  call: '0x34cadc2ff14d57d6c3f806b5d798c6a27642af2e'
  fn: mintStatus()(uint8)
  is: 3
  says: the mint status is Finished
  for:
  - what
- id: signer-set
  source: '0x34cadc2ff14d57d6c3f806b5d798c6a27642af2e'
  file: contracts/MasterchefMasatoshi.sol
  line: 95
  has: signerAddress = _signerAddress;
  says: the constructor sets the signer; no other line of this contract writes it
  for:
  - action
  - evidence-2
  - justification
- id: signer-slot
  storage: '0x34cadc2ff14d57d6c3f806b5d798c6a27642af2e'
  slot: '0x10'
  is: '0x000000000000000000000000e9a347e4bfbe5a219f3497b1ca3ac8568a99ed6c'
  says: the stored signer is 0xe9a347e4bfbe5a219f3497b1ca3ac8568a99ed6c
  for:
  - what
- id: signer-code
  code: '0xe9a347e4bfbe5a219f3497b1ca3ac8568a99ed6c'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: set-delegate
  source: '0x34cadc2ff14d57d6c3f806b5d798c6a27642af2e'
  file: contracts/MasterchefMasatoshi.sol
  lines:
  - 122
  - 124
  has: function setDaoDelegate(address _daoDelegate) external onlyOwner {
  says: the owner can point the delegate at new code
  for:
  - action
  - evidence-2
  - justification
- id: fallback
  source: '0x34cadc2ff14d57d6c3f806b5d798c6a27642af2e'
  file: contracts/MasterchefMasatoshi.sol
  line: 196
  has: let result := delegatecall(gas(), sload(daoDelegate.slot), ptr, calldatasize(), 0, 0)
  says: unknown calls run the delegate's code in this contract's storage
  for:
  - action
  - evidence-2
- id: owner
  call: '0x34cadc2ff14d57d6c3f806b5d798c6a27642af2e'
  fn: owner()(address)
  is: '0x9a88d47ebb4038e9d8479a9535fcca0d3f8ba73b'
  says: the owner that can set the delegate
  for:
  - action
  - evidence-2
- id: owner-live
  nonce: '0x9a88d47ebb4038e9d8479a9535fcca0d3f8ba73b'
  min: 2622
  says: the owner is an account that sends transactions
  for:
  - action
- id: public
  source: '0x34cadc2ff14d57d6c3f806b5d798c6a27642af2e'
  file: contracts/MasterchefMasatoshi.sol
  lines:
  - 160
  - 166
  has: require(mintPrice * amount <= msg.value, "a");
  says: mintPublic mints without a signature at mintPrice
  for:
  - what
- id: price
  call: '0x34cadc2ff14d57d6c3f806b5d798c6a27642af2e'
  fn: mintPrice()(uint256)
  is: 4206900000000000
  says: the public price is 0.0042069 ETH
  for:
  - what
- id: price-al
  call: '0x34cadc2ff14d57d6c3f806b5d798c6a27642af2e'
  fn: allowListMintPrice()(uint256)
  is: 4206900000000000
  says: the allowlist price is the same
  for:
  - what
- id: who-sends
  source: '0x34cadc2ff14d57d6c3f806b5d798c6a27642af2e'
  file: 'contracts/MasterchefMasatoshi.sol'
  line: 145
  has: 'require(hashMessage(msg.sender, address(this)) == messageHash, "i");'
  says: 'the signed data names the caller, so the user sends the call'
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
- who: r-34cadc2f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: MasterChefMasatoshi: the allowlist mint trusts one stored signer set only in the constructor; only
    installing new delegate code with setDaoDelegate can replace it. Moved to signer-upgrade-only, PQ-17 INFORMATIONAL.
    The mint is sold out; the old note''s claim that the signer is the owner was wrong. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyAddressSigner (MasterchefMasatoshi.sol:181) gates mintAllowList (146); signer set only at line 95; node: supply 6969 = cap, status Finished, setDaoDelegate + fallback delegatecall"
  claims: "22b8ac8a49638d85ee3ee7f414b4c3511bb8f3a11980914f157e1068b8a74ee6"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; only an upgrade replaces the key; nothing already paid or owed waits on it"
  claims: "2fab362fc04715c6c01be68f2d42b39eea3f712a9006774012fde39c5e50e870"
related: []
---

## What happens

This NFT's allowlist mint needs a signature from one stored key, recovered with ECDSA. If that key's account takes real code, allowlist mints fail. It is sold out (6,969 of 6,969) and its sale marked finished. A public mint at the same price needs no signature. Minters can't make the key vouch.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0x34cadc2ff14d57d6c3f806b5d798c6a27642af2e#code) compares the stored signer with the address ECDSA recovers; mintAllowList requires it.
- [The contract](https://etherscan.io/address/0x34cadc2ff14d57d6c3f806b5d798c6a27642af2e#code) sets the signer only in its constructor; the owner can install delegate code with setDaoDelegate.

## Reviewer notes

### Mechanism

mintAllowList (MasterchefMasatoshi.sol 138-158) requires mintStatus AllowList and not paused (143), the supply cap (144), a hash of sender and contract (145), and verifyAddressSigner (146), which compares signerAddress (slot 16, 0xe9a347e4...ed6c) with OpenZeppelin ECDSA recover of the eth-signed hash (181). A signer whose account has real code makes ecrecover return nothing under EIP-8151, so recover reverts and allowlist mints fail. signerAddress is written only in the constructor (95); no function of this contract or of its current delegate 0x082e44ad sets it. At the block totalSupply equals maxPossibleSupply (6,969) and mintStatus is Finished (3), so any mint with amount above zero fails the cap; maxPossibleSupply is written only in the constructor (91). The owner (an EOA with nonce 2,622) can set daoDelegate (122-124); the fallback (192-203) delegatecalls it for any unknown selector, so new delegate code can rewrite storage, raise the cap and replace the signer. changeMintStatus (130-136) lets the owner or the contract move Finished back to AllowList. The path is dormant, not closed for good. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: the claim that the signer is the owner: the signer is slot 16 (0xe9a347e4...ed6c, no code, nonce 0), the owner is 0x9a88d47e...a73b; Ownable's transferOwnership does not change the signer.
- Ruled out: a proxy: slot 0x11 is daoDelegate, reached only through the fallback for selectors this contract lacks; this contract's own code runs mintAllowList.
- Ruled out: an ERC-1271 path for a signer with code: verifyAddressSigner has none (line 181).
- Ruled out: the current delegate 0x082e44ad: its selectors (voting, withdraw, percent and duration settings) set neither the signer nor the cap, and its code has no DELEGATECALL, so a holders' vote cannot rewrite storage.
- Ruled out: a rated issue: no fixed gas amount (OpenZeppelin ECDSA forwards all gas) and nothing breaks with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
