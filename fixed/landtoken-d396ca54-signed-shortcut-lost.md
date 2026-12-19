---
id: landtoken-d396ca54-signed-shortcut-lost
format: 2
title: LandToken holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way to delegate, and only by moving to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd396ca541f501f5d303166c509e2045848df356b'
  name: LandToken
  code: verified
  code_url: https://etherscan.io/address/0xd396ca541f501f5d303166c509e2045848df356b#code
  copies: 5
  family: 36f9999f248bdb09ca11a493bc296015
  upgradeable: 'no'
  admin: '0x1a1d3644fc9906b1ee3d35842789a83d33e99943'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 256
impact: liveness
action: Tell holders to delegate before moving their account to real code, or to call delegate directly afterwards.
evidence_level: source
checks:
- id: token-name
  call: '0xd396ca541f501f5d303166c509e2045848df356b'
  fn: name()(string)
  is: 'Wilder Land: The Island'
  says: 'the token''s own name is Wilder Land: The Island'
  for:
  - evidence-3
- id: claim
  source: '0xd396ca541f501f5d303166c509e2045848df356b'
  file: contracts/land/LandToken.sol
  lines:
  - 92
  - 102
  has: MerkleProof.verify(proof, root, leaf)
  says: the public claim mints a token to the recipient named in a Merkle proof
  for:
  - evidence-3
  - what
- id: units
  source: '0xd396ca541f501f5d303166c509e2045848df356b'
  file: '@openzeppelin/contracts/token/ERC721/extensions/ERC721Votes.sol'
  lines:
  - 40
  - 42
  has: return balanceOf(account);
  says: 'an account''s voting units are its token balance: one token, one vote'
  for:
  - evidence-3
  - what
- id: supply
  call: '0xd396ca541f501f5d303166c509e2045848df356b'
  fn: getPastTotalSupply(uint256)(uint256)
  args:
  - 26438998
  is: 4444
  says: 4,444 voting units, one per token, were in circulation at the block
  for:
  - evidence-3
  - what
  - whose
- id: holds-none
  call: '0xd396ca541f501f5d303166c509e2045848df356b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd396ca541f501f5d303166c509e2045848df356b'
  is: 0
  says: the contract holds none of its own tokens
  for:
  - evidence-3
  - what
  - whose
- id: owner-holds-none
  call: '0xd396ca541f501f5d303166c509e2045848df356b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1a1d3644fc9906b1ee3d35842789a83d33e99943'
  is: 0
  says: the owner holds none of the tokens
  for:
  - evidence-3
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd396ca541f501f5d303166c509e2045848df356b'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: bysig-fn
  selector: '0xd396ca541f501f5d303166c509e2045848df356b'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has delegateBySig
  for:
  - what
- id: bysig-recover
  source: '0xd396ca541f501f5d303166c509e2045848df356b'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 137
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer from the ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: bysig-delegates
  source: '0xd396ca541f501f5d303166c509e2045848df356b'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 144
  has: _delegate(signer, delegatee);
  says: the recovered signer's own votes are delegated
  for:
  - evidence-1
  - justification
  - what
- id: bysig-live
  call: '0xd396ca541f501f5d303166c509e2045848df356b'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  - 2000000000
  - 27
  - '0xcac5f8db7b8cd9123f0f33d6f0f2d4ad71e77d3b3c4208527f54effc4d72767e'
  - '0x420e1516720c14437be35fa7b5f572f4932162ee551a78f08fe335e6cbfe7ff9'
  from: '0x63a840F4bbeCeE0bCE03aBC98c3F3278A0469bB4'
  reverts: false
  says: a valid signature from a key with no code is accepted at the block
  is: []
  for:
  - what
- id: bysig-empty
  call: '0xd396ca541f501f5d303166c509e2045848df356b'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  - 2000000000
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: 'an empty recovery is refused: the call reverts with ECDSA: invalid signature'
  for:
  - action
  - what
- id: ecdsa-empty
  source: '0xd396ca541f501f5d303166c509e2045848df356b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 142
  has: if (signer == address(0)) {
  says: an empty answer from the precompile is treated as an invalid signature
  for:
  - what
- id: no-1271
  bytecode: '0xd396ca541f501f5d303166c509e2045848df356b'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd396ca541f501f5d303166c509e2045848df356b'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: delegate-fn
  selector: '0xd396ca541f501f5d303166c509e2045848df356b'
  fn: delegate(address)
  says: the runtime code has a direct delegate
  for:
  - evidence-2
  - what
- id: delegate-direct
  source: '0xd396ca541f501f5d303166c509e2045848df356b'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 120
  - 122
  has: address account = _msgSender();
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-live
  call: '0xd396ca541f501f5d303166c509e2045848df356b'
  fn: delegate(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x63a840F4bbeCeE0bCE03aBC98c3F3278A0469bB4'
  reverts: false
  says: a direct delegate call from an account succeeds at the block
  is: []
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d396ca54, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-19, INFORMATIONAL: the Wilder Land NFT lets a holder delegate votes by ECDSA signature (Votes.delegateBySig
    128-145, recovery at 137) or by a direct delegate call (120-123), and neither ERC-1271 selector is in the 18,392-byte
    code, so a holder whose account takes real code loses only the signed way. The collection is in use: 4,444 voting
    units minted against Merkle proofs, neither the contract nor the owner holds one, and a direct delegate call
    succeeds at the block. The refuter agreed with no objection and re-ran the signed path (a valid signature from
    a code-less key is accepted at the block) and the direct call.'
- who: "reader-63"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers the signer with ECDSA and delegates its votes (Votes.sol 128-145) while delegate sets the same delegation for the caller directly, with no ERC-1271 path."
  claims: "50d7f0cc4528386d5f266a8681d5685c12605d817191ac942fa980ce5fbf48fe"
related: []
---

## What happens

The land token is a 4,444-piece NFT collection held by third parties, one vote per token. A holder delegates votes by ECDSA signature or by a direct delegate call. Under EIP-8151 a holder whose account takes real code loses the signature; an EIP-7702 delegation still works, as does a direct call.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xd396ca541f501f5d303166c509e2045848df356b#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [delegate](https://etherscan.io/address/0xd396ca541f501f5d303166c509e2045848df356b#code) delegates the caller's own votes with no signature.
- The [Wilder Land: The Island](https://etherscan.io/address/0xd396ca541f501f5d303166c509e2045848df356b#readContract) collection has 4,444 voting units, minted against Merkle proofs; neither the contract nor its owner holds one.

## Reviewer notes

### Mechanism

Votes.delegateBySig (lines 128-145) hashes a Delegation(delegatee, nonce, expiry) typed message, recovers the signer with ECDSA.recover (line 137), checks the nonce and delegates the recovered signer's voting units (line 144). ECDSA.recover turns the precompile's empty answer into address(0) (ECDSA.sol lines 139-142) and reverts (lines 23-33), so a signer whose account has real code is refused. Votes.delegate (lines 120-123) sets the same delegation for msg.sender with no signature, and a call of it at the block succeeds. ERC721Votes._getVotingUnits (lines 40-42) returns balanceOf, so each token is one voting unit; LandToken.claim (lines 92-102) mints a token against a Merkle proof. No ERC-1271 function exists in the source or in the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a holder with real code: neither isValidSignature selector is in the runtime code, and delegateBySig has no such branch (Votes.sol lines 128-145).
- Ruled out: another signed function: the only ECDSA recovery in the source is Votes.delegateBySig; claim and issue check Merkle proofs, and the token has no permit.
- Ruled out: a stored or fixed key: the recovered address is compared with nothing, it becomes the delegating account itself (Votes.sol line 144).
- Ruled out: an unused address: the collection has 4,444 voting units at the block, and 256 calls reached it in the 90 days before.
- Ruled out: a failure with nobody migrating: no fixed gas amount is given to the recovery (Votes.sol line 137 calls ECDSA.recover directly), and the study's record has no replay of this family that fails under the change.
- Ruled out: the four other addresses that run this code: the header facts, the supply and the balances are this address's own; each copy is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
