---
id: multimerkleminterv1-d6ad9ab4-rotate-signer-before-migrating
format: 2
title: Art minter refuses sales if its system key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a project's system key moves to real code; that project's artist sets and can replace
  the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd6ad9ab4f843038fdbf52bd7c066247380c744d5'
  name: MultiMerkleMinterV1
  code: verified
  code_url: https://etherscan.io/address/0xd6ad9ab4f843038fdbf52bd7c066247380c744d5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Give any project assigned to this minter a system key without real code, and replace it with updateSystemAddress
  before it moves.
evidence_level: source
checks:
- id: sig
  source: '0xd6ad9ab4f843038fdbf52bd7c066247380c744d5'
  file: contracts/tender/MultiMerkleMinterV1.sol
  line: 421
  has: _projectConfig.systemAddress, keccak256(abi.encodePacked(msg.sender, amount, _nonce)), sig),
  says: purchaseMMM checks a signature by the project's stored system address
  for:
  - evidence-1
  - what
- id: recover
  source: '0xd6ad9ab4f843038fdbf52bd7c066247380c744d5'
  file: contracts/tender/MultiMerkleMinterV1.sol
  line: 672
  has: return signedHash.recover(signature) == _systemAddress;
  says: the ECDSA-recovered address must equal the system address
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xd6ad9ab4f843038fdbf52bd7c066247380c744d5'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery goes through the ecrecover precompile
  for:
  - what
- id: rotate
  source: '0xd6ad9ab4f843038fdbf52bd7c066247380c744d5'
  file: contracts/tender/MultiMerkleMinterV1.sol
  lines:
  - 655
  - 657
  has: _projectConfig.systemAddress = _address;
  says: updateSystemAddress replaces a project's system key
  for:
  - action
  - evidence-1
  - justification
- id: artistgate
  source: '0xd6ad9ab4f843038fdbf52bd7c066247380c744d5'
  file: contracts/tender/MultiMerkleMinterV1.sol
  line: 136
  has: require(msg.sender == genArtCoreContract_Base.projectIdToArtistAddress(_projectId), "Only Artist");
  says: only the project's artist on the core contract may call it
  for:
  - action
  - evidence-1
  - justification
- id: soldout
  source: '0xd6ad9ab4f843038fdbf52bd7c066247380c744d5'
  file: contracts/tender/MultiMerkleMinterV1.sol
  line: 396
  has: require(!_projectConfig.maxHasBeenInvoked, "Max Invocations Reached");
  says: purchases stop once a project is marked sold out
  for:
  - what
- id: cfg0
  call: '0xd6ad9ab4f843038fdbf52bd7c066247380c744d5'
  fn: projectConfig(uint256)(bool,bool,uint8,uint8,uint24,address)
  args:
  - 0
  is:
  - true
  - true
  - 0
  - 3
  - 26
  - '0xbba167ca4334f0b3a6eaff346c2a2e23df0a193b'
  says: project 0 is marked sold out at 26 tokens, and its system key is 0xbba1...193b
  for:
  - evidence-2
  - what
- id: state0
  call: '0x959d2f3caf19d20bdbb4e0a4f21ca8a815eddf65'
  fn: projectStateData(uint256)(uint256,uint256,bool,bool,uint256,bool)
  args:
  - 0
  is:
  - 26
  - 26
  - true
  - false
  - 1683983555
  - true
  says: the core contract has minted 26 of project 0's 26 tokens
  for:
  - evidence-2
  - what
- id: minter0
  call: '0x3b90746ac1ccbfc5d6ac3a09d9930dc3b224a0f9'
  fn: getMinterForProject(uint256)(address)
  args:
  - 0
  is: '0xd6ad9ab4f843038fdbf52bd7c066247380c744d5'
  says: the minter filter assigns project 0 to this minter
  for:
  - evidence-2
  - what
- id: approved
  call: '0x3b90746ac1ccbfc5d6ac3a09d9930dc3b224a0f9'
  fn: isApprovedMinter(address)(bool)
  args:
  - '0xd6ad9ab4f843038fdbf52bd7c066247380c744d5'
  is: true
  says: this minter is still approved on the filter
  for:
  - what
- id: state2
  call: '0x959d2f3caf19d20bdbb4e0a4f21ca8a815eddf65'
  fn: projectStateData(uint256)(uint256,uint256,bool,bool,uint256,bool)
  args:
  - 2
  is:
  - 199
  - 250
  - true
  - true
  - 0
  - false
  says: project 2 has minted 199 of 250, so it is not sold out
  for:
  - what
- id: signer0
  code: '0xbba167ca4334f0b3a6eaff346c2a2e23df0a193b'
  is: empty
  says: the system key's account has no code at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd6ad9ab4f843038fdbf52bd7c066247380c744d5'
  is: 0
  says: the minter holds no ETH
  for:
  - notes
- id: cfg2
  call: '0xd6ad9ab4f843038fdbf52bd7c066247380c744d5'
  fn: projectConfig(uint256)(bool,bool,uint8,uint8,uint24,address)
  args:
  - 2
  is:
  - false
  - false
  - 0
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000'
  says: project 2 has no system key on this minter yet
  for:
  - action
- id: artist2
  call: '0x959d2f3caf19d20bdbb4e0a4f21ca8a815eddf65'
  fn: projectIdToArtistAddress(uint256)(address)
  args:
  - 2
  is: '0xb28f0c2643c9fcf181a37f0358ce779f00eee687'
  says: project 2's artist is a different account
  for:
  - action
- id: assign-gate
  source: '0x3b90746ac1ccbfc5d6ac3a09d9930dc3b224a0f9'
  file: contracts/minter-suite/MinterFilter/MinterFilterV1.sol
  lines:
  - 175
  - 182
  has: _onlyCoreAdminACLOrArtist(
  says: setMinterForProject is limited to the target project's artist or the core admin ACL
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-d6ad9ab4, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: project 0''s artist cannot assign another project to this minter; only that project''s
    artist (project 2''s is 0xb28f...e687) or the core admin ACL can (MinterFilterV1 lines 175-199); action/justification:
    replacing project 0''s system key does nothing because project 0 is sold out for good; the card should say that
    a project assigned later needs its artist to set a system key without code via updateSystemAddress (the card
    was edited after this answer)'
- who: reader-115, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MultiMerkleMinterV1 (Tender Flex minter): purchaseMMM sells a project''s tokens only with an
    ECDSA signature recovered to the project''s stored system key, no ERC-1271 path. PQ-17 migration notice, re-rated
    LOW to INFORMATIONAL: it breaks only if a system key''s account takes real code, and that project''s artist
    can replace the key with updateSystemAddress. Project 0, its only project, is sold out for good here; the minter
    stays approved, so another project''s artist or the core admin can assign a project to it. Corrections from
    the refuter: what-2 now says another project''s artist or the core admin assigns a project (not project 0''s
    artist), and the justification and action now speak of any project assigned later, since replacing project 0''s
    key changes nothing.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (MultiMerkleMinterV1.sol:661-673) only ecrecovers the stored systemAddress; project 0 is sold out and setMinterForProject can still assign this approved minter"
  claims: "0c9f866f6386ea3e09348def9c4cec467117f303c7d8b13d1334cf5f1040dfb1"
related: []
---

## What happens

This minter sells a project's tokens only with an ECDSA signature from the project's stored system key. Its one project sold all 26 tokens, so sales are stopped; another project's artist or the core admin can assign that project here. Then, if that key's account has real code, every purchase fails.

## Evidence

- [purchaseMMM](https://etherscan.io/address/0xd6ad9ab4f843038fdbf52bd7c066247380c744d5#code) requires the recovered signer to equal the project's system address; updateSystemAddress lets the artist replace it.
- Project 0, this minter's only project on the [minter filter](https://etherscan.io/address/0x3b90746ac1ccbfc5d6ac3a09d9930dc3b224a0f9#code), has minted 26 of 26 tokens.

## Reviewer notes

### Mechanism

purchaseMMM (lines 375-470) first requires maxHasBeenInvoked to be false (line 396), then calls isValidSignature with the project's stored systemAddress over keccak256(msg.sender, amount, nonce) (lines 420-423). isValidSignature (lines 661-673) recovers the eth-signed hash with OpenZeppelin ECDSA, which calls ecrecover (ECDSA.sol line 152) and compares with systemAddress; there is no ERC-1271 branch. updateSystemAddress (lines 655-658) is onlyArtist, the artist being the core's projectIdToArtistAddress (line 136). At the block: core Tender Flex 0x959d...df65 has projects 0-2; the minter filter 0x3b90...a0f9 assigns project 0 to this minter and projects 1 and 2 to 0x3340...a173. Project 0 here: maxHasBeenInvoked true, systemAddress 0xbba1...193b (no code, nonce 0), core invocations 26 of max 26. This minter is still approved on the filter, and setMinterForProject (filter lines 175-199) lets the target project's artist or the core admin ACL assign it to a valid project, e.g. project 2 (199 of 250 minted, artist 0xb28f...e687, no system key here yet); that artist would then set the stages and the system key. Project 0 stays sold out here, since the flag is re-derived from the core's counts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path closed for good: project 0 is sold out, but the filter still approves this minter and setMinterForProject (artist or core admin ACL) can assign it to project 2, which is not sold out, or a new project.
- Ruled out: an ERC-1271 or code-size path: isValidSignature (lines 661-673) only compares the ECDSA-recovered address.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all remaining gas.
- Ruled out: funds held: the minter forwards ETH in splitFundsETH and holds 0 ETH at the block; it takes no ERC-20 payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
