---
id: labgrownbeasts-edc536c6-rotate-signer-before-migrating
format: 2
title: NFT sale passes stop working if the signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xedc536c6e0028d13f31cf2c17850d728cfcf215b'
  name: LabGrownBeasts
  code: verified
  code_url: https://etherscan.io/address/0x6c29a6a401836b26b782a2990c973ead5d05e7ae#code
  proxy_of: '0x6c29a6a401836b26b782a2990c973ead5d05e7ae'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7c89db777433b91a5fe55ba0a5691e2538dc1ae7'
value:
  usd: 7
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setDesignatedSigner before moving the signer key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6c29a6a401836b26b782a2990c973ead5d05e7ae'
  file: contracts/utils/Whitelist.sol
  line: 43
  has: return ECDSAUpgradeable.recover(digest, _data.signature);
  says: the pass is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x6c29a6a401836b26b782a2990c973ead5d05e7ae'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - what
- id: compare1
  source: '0x6c29a6a401836b26b782a2990c973ead5d05e7ae'
  file: contracts/LabGrownBeasts.sol
  line: 120
  has: require(getSigner(_whitelist) == designatedSigner, "!Signer");
  says: beastsSale requires the pass to be signed by designatedSigner
  for:
  - evidence-1
  - justification
  - what
- id: compare2
  source: '0x6c29a6a401836b26b782a2990c973ead5d05e7ae'
  file: contracts/LabGrownBeasts.sol
  line: 158
  has: require(getSigner(_whitelist) == designatedSigner, "!Signer");
  says: labGrownBeastsSale requires the pass to be signed by designatedSigner
  for:
  - evidence-1
  - what
- id: compare3
  source: '0x6c29a6a401836b26b782a2990c973ead5d05e7ae'
  file: contracts/LabGrownBeasts.sol
  line: 195
  has: require(getSigner(_whitelist) == designatedSigner, "!Signer");
  says: postMintSale requires the pass to be signed by designatedSigner
  for:
  - evidence-1
  - what
- id: signer
  call: '0xedc536c6e0028d13f31cf2c17850d728cfcf215b'
  fn: designatedSigner()(address)
  is: '0x5f14c328672e0c3fd752f53561266d2d5d48b3f9'
  says: one signer key is stored at the block
  for:
  - what
- id: signercode
  code: '0x5f14c328672e0c3fd752f53561266d2d5d48b3f9'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - notes
- id: setter
  source: '0x6c29a6a401836b26b782a2990c973ead5d05e7ae'
  file: contracts/LabGrownBeasts.sol
  lines:
  - 275
  - 278
  has: function setDesignatedSigner(address _signer) external onlyOwner { require(_signer != address(0), "Invalid
    address provided"); designatedSigner = _signer; }
  says: the owner can replace the signer key
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xedc536c6e0028d13f31cf2c17850d728cfcf215b'
  fn: owner()(address)
  is: '0x95fe5e650e2fc9381bbc42c492b5a66e00ca7fa6'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x95fe5e650e2fc9381bbc42c492b5a66e00ca7fa6'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x95fe5e650e2fc9381bbc42c492b5a66e00ca7fa6'
  is: 114
  says: the owner has sent 114 transactions
  for:
  - evidence-2
- id: beasts
  call: '0xedc536c6e0028d13f31cf2c17850d728cfcf215b'
  fn: beasts()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1665838800
  - 1665751500
  - 16
  - 1
  - 1000000000000000
  says: the first sale ended at 1665751500 (2022-10-14)
  for:
  - what
- id: labgrown
  call: '0xedc536c6e0028d13f31cf2c17850d728cfcf215b'
  fn: labGrownBeasts()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1665838800
  - 1665762300
  - 16
  - 2
  - 1000000000000000
  says: the second sale ended at 1665762300 (2022-10-14)
  for:
  - what
- id: postmint
  call: '0xedc536c6e0028d13f31cf2c17850d728cfcf215b'
  fn: postMint()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1665571047
  - 1665579047
  - 20
  - 3
  - 1000000000000000
  says: the third sale ended at 1665579047 (2022-10-12)
  for:
  - what
- id: settime
  source: '0x6c29a6a401836b26b782a2990c973ead5d05e7ae'
  file: contracts/LabGrownBeasts.sol
  lines:
  - 295
  - 301
  has: function setBeastsStartTime(uint _time) external onlyOwner {
  says: the owner can set new sale times
  for:
  - what
- id: withdraw
  source: '0x6c29a6a401836b26b782a2990c973ead5d05e7ae'
  file: contracts/LabGrownBeasts.sol
  lines:
  - 222
  - 225
  has: function withdraw() external onlyOwner { require(treasury != address(0), "Treasury address not set"); treasury.transfer(address(this).balance);
    }
  says: the ETH held is sale proceeds that only the owner withdraws, to the treasury
  for:
  - whose
- id: treasury
  call: '0xedc536c6e0028d13f31cf2c17850d728cfcf215b'
  fn: treasury()(address)
  is: '0x95fe5e650e2fc9381bbc42c492b5a66e00ca7fa6'
  says: the treasury is the owner
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xedc536c6e0028d13f31cf2c17850d728cfcf215b'
  is: 4000000000000000
  says: the proxy holds 0.004 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-edc536c6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LabGrownBeasts behind a proxy (verified): the three whitelist sales mint only for passes signed
    by one stored key, designatedSigner, ECDSA only; the owner (a live EOA) can replace it with setDesignatedSigner:
    migration notice, INFORMATIONAL (PQ-17), down from the study''s LOW. The sale windows ended in 2022 but the
    owner can reopen them (not paused, 36 tokens left under the cap), so dormant. The 0.004 ETH goes only to the
    owner''s treasury (whose: operator). The refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all three sales require getSigner == designatedSigner (LabGrownBeasts.sol:120,158,195) via ECDSA only; onlyOwner setDesignatedSigner (275-278); owner EOA nonce 114; end times in Oct 2022"
  claims: "1f28b6b65dbe062921c3360c01597343bf60dbd3574bde324e150dc67a1f37e9"
related: []
---

## What happens

LabGrownBeasts sells NFTs in whitelist sales to buyers who carry a pass signed with ECDSA by one stored signer key. All three sales ended in October 2022; the owner can set new sale times. If the signer's account takes real code, passes stop verifying; an EIP-7702 delegation keeps working.

## Evidence

- [beastsSale](https://etherscan.io/address/0x6c29a6a401836b26b782a2990c973ead5d05e7ae#code) and the two other sales require the address recovered from the pass to equal designatedSigner.
- [setDesignatedSigner](https://etherscan.io/address/0x6c29a6a401836b26b782a2990c973ead5d05e7ae#code) lets the owner, an account that has sent 114 transactions, replace the signer key.

## Reviewer notes

### Mechanism

The proxy runs LabGrownBeasts. beastsSale, labGrownBeastsSale and postMintSale (lines 113-217) each require getSigner(_whitelist) == designatedSigner, plus the list type, the sender and a time window. getSigner (Whitelist.sol line 20-22) hashes the pass as EIP-712 and calls ECDSAUpgradeable.recover, which calls ecrecover. Under EIP-8151 ecrecover returns nothing for a signer whose account has real code, so recover reverts and every pass fails. setDesignatedSigner (lines 275-278) is onlyOwner; owner() is an EOA with nonce 114, which also owns the ProxyAdmin. At the block the contract is not paused, 50 of 167 tokens are minted (cap 167 minus reserve 81 leaves room), and all three sale windows ended in October 2022; the owner can reopen them with the start and end time setters.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: getSigner only calls ECDSAUpgradeable.recover (Whitelist.sol line 43).
- Ruled out: a signer key that is already a contract or unset: designatedSigner is 0x5f14c328672e0c3fd752f53561266d2d5d48b3f9, with no code at the block.
- Ruled out: a path closed for good: the windows ended, but the owner is a live EOA and the time setters (lines 295-341) can reopen them.
- Ruled out: a direct path: airDrop (lines 95-105) lets the owner mint from the reserve without a pass, but buyers have no way to mint without one.
- Ruled out: a breakage with nobody migrating: recover forwards all gas to the precompile; no fixed gas amount is in the path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
