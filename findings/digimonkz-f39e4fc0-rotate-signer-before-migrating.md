---
id: digimonkz-f39e4fc0-rotate-signer-before-migrating
format: 2
title: DigiMonkz claim signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims fail only if the signer key's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf39e4fc07405e408befd2a5f138810e90f0a837c'
  name: DigiMonkz
  code: verified
  code_url: https://etherscan.io/address/0xac990bf221bb7f35802e8e0e35a5e334234e60d7#code
  proxy_of: '0xac990bf221bb7f35802e8e0e35a5e334234e60d7'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf38c07dceb37f46ee7556af12d3809ed14af1862'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the claim signer with setSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: claimfn
  source: '0xac990bf221bb7f35802e8e0e35a5e334234e60d7'
  file: contracts/V1/DigiMonkz.sol
  line: 69
  has: require(checkValidity(signature, "digimonkz:claim"), "invalid");
  says: claim requires a valid signature over the caller and the claim action
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xac990bf221bb7f35802e8e0e35a5e334234e60d7'
  file: contracts/V1/DigiMonkz.sol
  lines:
  - 52
  - 57
  has: ECDSA.recover( ECDSA.toEthSignedMessageHash( keccak256(abi.encodePacked(msg.sender, action)) ), signature
  says: the signature is recovered with ECDSA over the caller's address and the action
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xac990bf221bb7f35802e8e0e35a5e334234e60d7'
  file: contracts/V1/DigiMonkz.sol
  lines:
  - 58
  - 59
  has: ) == signer, "invalid signature"
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: once
  source: '0xac990bf221bb7f35802e8e0e35a5e334234e60d7'
  file: contracts/V1/DigiMonkz.sol
  lines:
  - 70
  - 72
  has: require(!hasClaimed[msg.sender], "Already claimed"); hasClaimed[msg.sender] = true; safeMint(msg.sender,
    1);
  says: each address claims one token once
  for:
  - what
- id: window
  source: '0xac990bf221bb7f35802e8e0e35a5e334234e60d7'
  file: contracts/V1/DigiMonkz.sol
  lines:
  - 65
  - 67
  has: claimStartAfter > 0 && block.timestamp >= claimStartAfter, "claim not started"
  says: claims run only once a start time is set and reached
  for:
  - evidence-3
- id: cap
  source: '0xac990bf221bb7f35802e8e0e35a5e334234e60d7'
  file: contracts/V1/DigiMonkz.sol
  line: 76
  has: require(_totalMinted() + quantity <= MAX_SUPPLY, "exceed MAX_SUPPLY");
  says: a mint fails once total minted reaches MAX_SUPPLY
  for:
  - evidence-3
  - what
- id: maxinit
  source: '0xac990bf221bb7f35802e8e0e35a5e334234e60d7'
  file: contracts/V1/DigiMonkz.sol
  line: 34
  has: MAX_SUPPLY = 111;
  says: initialize sets the cap to 111
  for:
  - notes
- id: setsigner
  source: '0xac990bf221bb7f35802e8e0e35a5e334234e60d7'
  file: contracts/V1/DigiMonkz.sol
  lines:
  - 37
  - 39
  has: function setSigner(address addr) external onlyOwner { signer = addr; }
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: upgrade
  source: '0xf39e4fc07405e408befd2a5f138810e90f0a837c'
  file: TransparentUpgradeableProxy.sol
  line: 91
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy's admin can install a new implementation
  for:
  - what
- id: no1271
  bytecode: '0xac990bf221bb7f35802e8e0e35a5e334234e60d7'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 selector, plain or shifted
  for:
  - evidence-1
  - what
- id: admin
  storage: '0xf39e4fc07405e408befd2a5f138810e90f0a837c'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0xf38c07dceb37f46ee7556af12d3809ed14af1862'
  says: the proxy admin that can upgrade it
  for:
  - what
- id: adminowner
  call: '0xf38c07dceb37f46ee7556af12d3809ed14af1862'
  fn: owner()(address)
  is: '0x19a5cffc4807da3a80872e56f5ceafa170c2c676'
  says: the proxy admin is owned by a non-zero address, which can upgrade the proxy
  for:
  - what
- id: owner
  call: '0xf39e4fc07405e408befd2a5f138810e90f0a837c'
  fn: owner()(address)
  is: '0x3b88d3ee6a49a25a82f7b226f8728a4de10cc583'
  says: the proxy's owner, which can call setSigner, is a non-zero address
  for:
  - action
  - evidence-2
  - justification
- id: signer
  storage: '0xf39e4fc07405e408befd2a5f138810e90f0a837c'
  slot: '0x6c'
  is: '0x7777c743db071bc5c825ce1b2e922c1ea3b5f5c8'
  says: the stored claim signer is set
  for:
  - action
  - what
- id: signercode
  code: '0x7777c743db071bc5c825ce1b2e922c1ea3b5f5c8'
  is: empty
  says: 'the signer has no code today: a plain key account'
  for:
  - what
- id: minted
  storage: '0xf39e4fc07405e408befd2a5f138810e90f0a837c'
  slot: '0x2569078dfb4b0305704d3008e7403993ae9601b85f7ae5e742de3de8f8011c40'
  is: 111
  says: 'ERC721A _currentIndex (start id 0): 111 tokens minted'
  for:
  - evidence-3
  - what
- id: maxsupply
  call: '0xf39e4fc07405e408befd2a5f138810e90f0a837c'
  fn: MAX_SUPPLY()(uint256)
  is: 111
  says: the cap is 111
  for:
  - evidence-3
  - what
- id: start
  call: '0xf39e4fc07405e408befd2a5f138810e90f0a837c'
  fn: claimStartAfter()(uint256)
  is: 1
  says: the claim start time is 1, so the claim window has been open since it was set
  for:
  - evidence-3
- id: inited
  storage: '0xf39e4fc07405e408befd2a5f138810e90f0a837c'
  slot: '0x0'
  is: 1
  says: the proxy is initialized, so initialize cannot run again to reset the cap
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r7-f39e4fc0, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Confirmed PQ-17 (DigiMonkz): claims are dormant at 111 of 111 minted; only a proxy upgrade could
    reopen them. The refuter agreed and the card check accepted.'
- who: "reader-75"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim checks ECDSA signer only (DigiMonkz.sol 47-73, no 1271), owner setSigner (37-39); node reads 111 of 111 minted, start 1, initialized, live proxy admin: dormant path reopenable by upgrade, as stated"
  claims: "69453944186af5d318dbea6adedb6f4bc492d266d5eb43adeab1765630a1a781"
related: []
---

## What happens

This NFT mints one free token per caller who shows a claim signature from a stored signer key, checked with ECDSA only. If that key's account takes real code, claims fail; an EIP-7702 delegation keeps working. All 111 tokens of the cap are minted, so claims revert; an upgrade could reopen them.

## Evidence

- [checkValidity](https://etherscan.io/address/0xac990bf221bb7f35802e8e0e35a5e334234e60d7#code) recovers the claim signature with ECDSA and requires it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0xac990bf221bb7f35802e8e0e35a5e334234e60d7#code) lets the owner replace the signer key.
- [The proxy](https://etherscan.io/address/0xf39e4fc07405e408befd2a5f138810e90f0a837c#readProxyContract) has minted 111 tokens of its 111 cap, and its claim window is open.

## Reviewer notes

### Mechanism

claim (DigiMonkz.sol 64-73) requires claimStartAfter > 0 and block.timestamp >= claimStartAfter, then checkValidity (47-62): ECDSA.recover of the eth-signed hash of (msg.sender, 'digimonkz:claim') must equal the private signer (slot 0x6c). Then hasClaimed[msg.sender] must be false, and safeMint (75-78) requires _totalMinted() + 1 <= MAX_SUPPLY. MAX_SUPPLY is written in initialize (line 34) and in no other line of DigiMonkz.sol; the proxy is initialized (slot 0), so only a new implementation installed by the proxy admin can raise it. setSigner (37-39) and setClaimStartAfter (43-45) are onlyOwner. The address is a transparent proxy whose EIP-1967 slot points to the DigiMonkz implementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: checkValidity has none (lines 47-62), and the implementation's code holds no ERC-1271 selector in either form.
- Ruled out: a direct twin of the signed claim: the owner's airdrop (lines 82-99) mints to others, not the claimant's own act, and the same cap applies.
- Ruled out: a burn that would free supply: the cap counts _totalMinted, which never decreases, and the contract has no public burn.
- Ruled out: the implementation 0xac990bf2 as the address in use: its row was removed; this proxy is the address users call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
