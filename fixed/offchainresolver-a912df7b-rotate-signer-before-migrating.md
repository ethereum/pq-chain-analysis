---
id: offchainresolver-a912df7b-rotate-signer-before-migrating
format: 2
title: ENS resolver stops answering if its gateway signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa912df7bb8b0a531800df47dcd4cfe9bd533d33a'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0xa912df7bb8b0a531800df47dcd4cfe9bd533d33a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8229690d22a03929835be30ed2a6f7a6f9a6df50'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new gateway signer with setSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa912df7bb8b0a531800df47dcd4cfe9bd533d33a'
  file: src/OffchainResolver.sol
  lines:
  - 140
  - 145
  has: require(recovered == signerAddress, "invalid signature");
  says: the gateway's signature is recovered with ecrecover and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0xa912df7bb8b0a531800df47dcd4cfe9bd533d33a'
  file: src/OffchainResolver.sol
  lines:
  - 156
  - 158
  has: signerAddress = _signer;
  says: setSigner replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: onlyowner
  source: '0xa912df7bb8b0a531800df47dcd4cfe9bd533d33a'
  file: src/OffchainResolver.sol
  lines:
  - 35
  - 37
  has: require(msg.sender == owner, "not owner");
  says: setSigner can be called only by the owner
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xa912df7bb8b0a531800df47dcd4cfe9bd533d33a'
  fn: owner()(address)
  is: '0x8229690d22a03929835be30ed2a6f7a6f9a6df50'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x8229690d22a03929835be30ed2a6f7a6f9a6df50'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: signer
  call: '0xa912df7bb8b0a531800df47dcd4cfe9bd533d33a'
  fn: signerAddress()(address)
  is: '0x85fa13511d170fbe173761b63d7f8dd4a6f6bf1a'
  says: the stored signer at the block
  for:
  - what
- id: signercode
  code: '0x85fa13511d170fbe173761b63d7f8dd4a6f6bf1a'
  is: empty
  says: the signer is an account without code at the block
  for:
  - what
- id: gateway
  call: '0xa912df7bb8b0a531800df47dcd4cfe9bd533d33a'
  fn: gatewayURLs(uint256)(string)
  args:
  - 0
  is: https://gateway.ensub.org/lookup/{sender}/{data}
  says: the resolver points clients to an off-chain gateway
  for:
  - what
- id: set
  logs: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  topic: '0x335721b01866dc23fbee8b6b2c7b1e14d6f05c28cd35a2c934239f94095602a0'
  topics:
  - '0x9548b253d5c2c63905c3b5df0257bf3f343582d80f4a993423664a9e09d1e980'
  from: 24943743
  to: 24943743
  has: a912df7bb8b0a531800df47dcd4cfe9bd533d33a
  says: the ENS registry set this resolver for one name
  for:
  - what
- id: moved
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x9548b253d5c2c63905c3b5df0257bf3f343582d80f4a993423664a9e09d1e980'
  is: '0xb300e09e6c4f901409b809e7924cf68a2a429014'
  says: the registry names another resolver for that name at the block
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
- who: r-a912df7b, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''The one ENS name set to it'' is unproven: the checks show only that node 0x9548...
    was set to it and moved away, not that no other name uses it; the card should say ''An ENS name set to it now
    uses another resolver'' or back the count with a full NewResolver scan since deployment (block 24,915,440) (the
    card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The refuter''s one objection is fixed: the card no longer says that only one ENS name ever used this
    resolver'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof needs the stored signer; the live owner replaces it; the registry shows the name moved to another resolver: PQ-17, INFORMATIONAL."
  claims: "5524f5f90c8d0605d7197ce3a96141dd8814680b5e9508cb745918f0dd311b24"
related: []
---

## What happens

This ENS resolver accepts a name's records from its off-chain gateway only with an ECDSA signature of one stored signer. If that signer's account takes real code, every signed answer is refused; an EIP-7702 delegation keeps working. An ENS name once set to it now uses another resolver.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0xa912df7bb8b0a531800df47dcd4cfe9bd533d33a#code) recovers the gateway's signature with ecrecover and requires it to equal the stored signer.
- The [owner](https://etherscan.io/address/0x8229690d22a03929835be30ed2a6f7a6f9a6df50) can replace the signer with setSigner.

## Reviewer notes

### Mechanism

resolve reverts with OffchainLookup pointing clients to the stored gateway URL. resolveWithProof (lines 108-147) decodes the gateway's result, expiry and signature, rebuilds the signed hash, recovers it with ecrecover under the Ethereum signed message prefix and requires the recovered address to equal signerAddress (line 145). setSigner (lines 156-159) is onlyOwner (lines 35-38) and replaces signerAddress. At the block the owner is an account with no code and 43 transactions, and the signer an account with no code and 10 transactions. Contenthash records set on chain by the owner (lines 62-73) are read without a signature and are not affected.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: resolveWithProof has none (lines 140-146).
- Ruled out: a key already unset or a contract: signerAddress is an account without code at the block.
- Ruled out: funds at stake: the contract has no payable or token-moving function in its source; the tool valued it at 0.
- Ruled out: a gas fault under the change alone: ecrecover is called with all gas, not a fixed amount (line 140).
- Ruled out: a name that uses it now: one name's registry entry was ever set to this resolver (NewResolver logs of the ENS registry, XATU, blocks 12,000,000 to 26,720,000), and at the block the registry names another resolver for it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
