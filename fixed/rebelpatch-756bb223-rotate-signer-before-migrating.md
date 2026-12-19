---
id: rebelpatch-756bb223-rotate-signer-before-migrating
format: 2
title: Rebel Patch signed mints stop if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x756bb22343052d10a58f1b77791f6ef47192b91a'
  name: RebelPatch
  code: verified
  code_url: https://etherscan.io/address/0x756bb22343052d10a58f1b77791f6ef47192b91a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe853e2e62047f0c53f60632393a5ff2a1848f70d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSignerAddress before the current signer's account takes real code, if minting resumes.
evidence_level: source
checks:
- id: recover
  source: '0x756bb22343052d10a58f1b77791f6ef47192b91a'
  file: RebelPatch.sol
  line: 1976
  has: require(messageHash.recover(signature) == _signerAddress, "Unrecognizable Hash");
  says: mint requires the ECDSA-recovered signer to equal the stored signer key
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x756bb22343052d10a58f1b77791f6ef47192b91a'
  file: RebelPatch.sol
  line: 1938
  has: function setSignerAddress(address addr) external onlyOwner {
  says: setSignerAddress is owner-only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter-body
  source: '0x756bb22343052d10a58f1b77791f6ef47192b91a'
  file: RebelPatch.sol
  line: 1939
  has: _signerAddress = addr;
  says: setSignerAddress replaces the stored signer key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0x756bb22343052d10a58f1b77791f6ef47192b91a'
  slot: 10
  is: '0x000000000000000000000000b403d77946b4ac4fc7ca2ee1059e73f1b72d6e93'
  says: the stored signer key is 0xb403...6e93, one address
  for:
  - what
- id: signer-code
  code: '0xb403d77946b4ac4fc7ca2ee1059e73f1b72d6e93'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x756bb22343052d10a58f1b77791f6ef47192b91a'
  fn: owner()(address)
  is: '0xe853e2e62047f0c53f60632393a5ff2a1848f70d'
  says: the owner at the block
  for:
  - evidence-2
- id: paused
  call: '0x756bb22343052d10a58f1b77791f6ef47192b91a'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: paused-mint
  call: '0x756bb22343052d10a58f1b77791f6ef47192b91a'
  fn: mint(bytes,string,uint256)(uint256)
  args:
  - '0x00'
  - x
  - 1
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Pausable: paused'
  says: a mint reverts because the contract is paused
  for:
  - evidence-2
  - what
- id: rotate-call
  call: '0x756bb22343052d10a58f1b77791f6ef47192b91a'
  data: '0x046dc1660000000000000000000000000000000000000000000000000000000000000001'
  from: '0xe853e2e62047f0c53f60632393a5ff2a1848f70d'
  is: 0x
  says: setSignerAddress called by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: unpause-call
  call: '0x756bb22343052d10a58f1b77791f6ef47192b91a'
  data: '0x3f4ba83a'
  from: '0xe853e2e62047f0c53f60632393a5ff2a1848f70d'
  is: 0x
  says: unpause called by the owner succeeds at the block
  for:
  - action
  - evidence-2
- id: airdrop-call
  call: '0x756bb22343052d10a58f1b77791f6ef47192b91a'
  fn: airdrop(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000002'
  from: '0xe853e2e62047f0c53f60632393a5ff2a1848f70d'
  is: 69
  says: the owner mints a patch without a signature at the block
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
- who: r-756bb223, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL (PQ-17): RebelPatch mints only with a signature from one stored key;
    the owner (EOA with EIP-7702 delegation, nonce 70) can setSignerAddress, unpause and airdrop without a signature,
    all passing at the block. Minting paused at the block. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the signed path recovers with ECDSA and compares with the stated stored signer, no ERC-1271 path exists, the owner or admin can replace the key as the calls at the block show, and no other card covers this address."
  claims: "c3fdde13c5146690627187e944a79eaa2961a61dc1cfbc1fa7af283cab7c1bfc"
related: []
---

## What happens

This NFT contract mints a patch only with a message signed by one stored key; the owner can replace that key and can mint without a signature. Minting is paused at this block. If that key's account takes real code, signed mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x756bb22343052d10a58f1b77791f6ef47192b91a#code) requires the recovered signer to equal the stored key, which the owner-only setSignerAddress replaces.
- The [owner](https://etherscan.io/address/0xe853e2e62047f0c53f60632393a5ff2a1848f70d) can call setSignerAddress and unpause at this block; a mint now reverts as paused.

## Reviewer notes

### Mechanism

mint (lines 1965-1984) is whenNotPaused, requires the caller to be tx.origin, and recovers an EIP-191 signature over (sender, qty, nonce) with OpenZeppelin ECDSA; the recovered address must equal _signerAddress (line 1976), initialised to 0xb403...6e93 (line 1915; storage slot 10 holds it at the block). setSignerAddress (lines 1938-1940, onlyOwner) overwrites it. airdrop (lines 1987-1994, onlyOwner) mints without any signature. pause/unpause are onlyOwner. At block 26,438,999 the contract is paused, totalSupply(0) is 68 of MAX_Tokens 200, and the owner 0xe853...f70d (an EOA with an EIP-7702 delegation, nonce 70) can call setSignerAddress, unpause and airdrop (eth_call from the owner succeeds).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: mint compares only the ECDSA-recovered address with _signerAddress (line 1976).
- Ruled out: a key already with code: the signer 0xb403...6e93 has no code at the block (nonce 6).
- Ruled out: path closed for good: the contract is paused, but the owner is live and unpause succeeds from it at the block.
- Ruled out: a proxy or implementation-only code: the tool reads no proxy slots and no copies of this code.
- Ruled out: a rated break by itself: the recovery forwards all gas through Solidity's ecrecover; no fixed gas amount appears in the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
