---
id: contract-4743354c-own-signature-only-exit
format: 2
title: VIA Shopper Tote claims stop when a holder's account takes real code
status: candidate
severity: INFORMATIONAL
justification: A claim needs a signature that recovers to the token's owner; once that account takes real code,
  it stops recovering.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  label: VIA Shopper Tote MM (VIATT)
  code: bytecode
  code_url: https://etherscan.io/address/0x4743354ce716a60e643e65f9c48691dd6ab66e5f#code
  copies: 4
  family: 9aa29188843c6123c85641a231a376d0
  upgradeable: 'no'
  admin: '0xacbedd39d639056e9f43eccc7886f61d96aff041'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell each holder to record the token's claim before that account takes real code.
evidence_level: bytecode
checks:
- id: codeaddr
  code: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  is: contract
  bytes: 13431
  says: the address holds contract code, 13,431 bytes
  for:
  - notes
- id: name
  call: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  fn: name()(string)
  args: []
  is: VIA Shopper Tote MM
  says: the token's name, which also gives the collection its public label
  for:
  - notes
- id: authowner
  call: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  data: '0xe9226e8e000000000000000000000000acbedd39d639056e9f43eccc7886f61d96aff041'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the contract owner's authorization level is 0
  for:
  - what
- id: authoperator
  call: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  data: '0xe9226e8e00000000000000000000000034d99d781b84d6b9769d2728df17ec484e76e977'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the address that minted token 14 holds authorization level 1
  for:
  - what
- id: authgate
  bytecode: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  has: '0x5b336000908152600c602052604090205460019081111561078557'
  says: the claim function reads the caller's authorization level and requires at least 1 before anything else
  for:
  - what
- id: ownerverify
  bytecode: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  has: '0x6107e26107db86610cfc565b848461197556'
  says: the claim function reads the token's owner and passes it to the signature check
  for:
  - evidence-1
  - what
- id: eq
  bytecode: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  has: '0x6001600160a01b0383166119f28383611fc4565b6001600160a01b031614'
  says: the signature is recovered by the recover helper and the recovered address is compared, masked, with the
    value passed in
  for:
  - evidence-1
  - justification
  - what
- id: notowner
  bytecode: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  has: '0x6f39b4b3b732b9103737ba1037bbb732b9'
  says: a failed comparison reverts with the message signer not owner
  for:
  - evidence-1
  - justification
  - what
- id: recoversite
  bytecode: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  has: '0x60019060a0016020604051602081039080840390855afa'
  says: the recovery calls the precompile at address 1 with all remaining gas, through GAS followed by STATICCALL
  for:
  - justification
- id: no1271
  selector: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer's account through the final ERC-1271 interface
  for:
  - justification
  - what
- id: directpath
  bytecode: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  has: '0x6112f58361148b56'
  says: a second function records the claim without a signature, asking the same claimable check first
  for:
  - what
- id: supply
  call: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  fn: totalSupply()(uint256)
  args: []
  is: 14
  says: the collection has 14 tokens
  for:
  - evidence-2
- id: claim1
  call: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  fn: claimAvailable(uint256)(bool)
  args:
  - 1
  is: true
  says: token 1 is still claimable
  for:
  - action
  - evidence-2
  - what
- id: claim2
  call: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  fn: claimAvailable(uint256)(bool)
  args:
  - 2
  is: true
  says: token 2 is still claimable
  for:
  - what
- id: claim3
  call: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  fn: claimAvailable(uint256)(bool)
  args:
  - 3
  is: true
  says: token 3 is still claimable
  for:
  - what
- id: claim4
  call: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  fn: claimAvailable(uint256)(bool)
  args:
  - 4
  is: true
  says: token 4 is still claimable
  for:
  - what
- id: claim5
  call: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  fn: claimAvailable(uint256)(bool)
  args:
  - 5
  is: true
  says: token 5 is still claimable
  for:
  - what
- id: claim6
  call: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  fn: claimAvailable(uint256)(bool)
  args:
  - 6
  is: true
  says: token 6 is still claimable
  for:
  - what
- id: claim7
  call: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  fn: claimAvailable(uint256)(bool)
  args:
  - 7
  is: true
  says: token 7 is still claimable
  for:
  - what
- id: claim8
  call: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  fn: claimAvailable(uint256)(bool)
  args:
  - 8
  is: true
  says: token 8 is still claimable
  for:
  - what
- id: claim9
  call: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  fn: claimAvailable(uint256)(bool)
  args:
  - 9
  is: true
  says: token 9 is still claimable
  for:
  - what
- id: claim10
  call: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  fn: claimAvailable(uint256)(bool)
  args:
  - 10
  is: true
  says: token 10 is still claimable
  for:
  - what
- id: claim11
  call: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  fn: claimAvailable(uint256)(bool)
  args:
  - 11
  is: true
  says: token 11 is still claimable
  for:
  - what
- id: claim12
  call: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  fn: claimAvailable(uint256)(bool)
  args:
  - 12
  is: true
  says: token 12 is still claimable
  for:
  - what
- id: claim13
  call: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  fn: claimAvailable(uint256)(bool)
  args:
  - 13
  is: true
  says: token 13 is still claimable
  for:
  - what
- id: claim14
  call: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  fn: claimAvailable(uint256)(bool)
  args:
  - 14
  is: true
  says: token 14 is still claimable
  for:
  - evidence-2
  - what
- id: uri
  call: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  fn: tokenURI(uint256)(string)
  args:
  - 1
  is: ipfs://bafybeifcq4f263lam4gfl4mpz7qpyybfhcrjbroorcsyiv4ibg4kcxbzje/claimable.json
  says: token 1's metadata is the claimable placeholder file
  for:
  - evidence-2
- id: uri2
  call: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  fn: tokenURI(uint256)(string)
  args:
  - 2
  is: ipfs://bafybeifcq4f263lam4gfl4mpz7qpyybfhcrjbroorcsyiv4ibg4kcxbzje/claimable.json
  says: token 2's metadata is the claimable placeholder file
  for:
  - evidence-2
- id: uri14
  call: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  fn: tokenURI(uint256)(string)
  args:
  - 14
  is: ipfs://bafybeifcq4f263lam4gfl4mpz7qpyybfhcrjbroorcsyiv4ibg4kcxbzje/claimable.json
  says: token 14's metadata is the claimable placeholder file
  for:
  - evidence-2
- id: ownerof1
  call: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x966DA341Aab848924e3b521591EcFADD9DEccC07'
  says: token 1's holder, whose key must sign its claim
  for:
  - notes
- id: simsig
  call: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  data: '0x25e4be9400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f5f37bc949d0e1c9b971406aea8502e7bbf77d3bedc229c098da76c4b9442cd72cad7429676fe6af37af6b96434c75f709069688029e748e9c84dd83204ad8031b'
  from: '0x34d99d781b84d6b9769d2728df17ec484e76e977'
  reverts_with: signer not owner
  says: a live call from the level-1 operator with a valid signature from another key reverts at the owner comparison
  for:
  - action
  - evidence-1
  - what
- id: simunauth
  call: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  data: '0x25e4be9400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f5f37bc949d0e1c9b971406aea8502e7bbf77d3bedc229c098da76c4b9442cd72cad7429676fe6af37af6b96434c75f709069688029e748e9c84dd83204ad8031b'
  from: '0x2cce01b2dbfcf124030eb1d00b41a6015f1f7279'
  reverts_with: '0x8e4a23d6'
  says: the same call from an address without authorization reverts with the custom Unauthorized error, naming the
    caller
  for:
  - notes
- id: simdirect
  call: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  data: '0xb5d081380000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x34d99d781b84d6b9769d2728df17ec484e76e977'
  reverts_with: '0x8e4a23d6'
  says: the signature-free claim reverts with Unauthorized for the level-1 operator, so only a level-2 address could
    use it
  for:
  - what
- id: minttx
  tx: '0x267f5eb817fb591eba1645eddb4aa94999c02c76223eb7d7cfce0984583712cc'
  to: '0x4743354ce716a60e643e65f9c48691dd6ab66e5f'
  ok: true
  says: the address's latest call, in October 2026, minted token 14 and succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4743354c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: VIA Shopper Tote MM redemption collection (bytecode evidence, card stays a candidate): the signed
    claim records a token''s redemption only when a signature recovers to the token''s current owner (ownerOf),
    with no ERC-1271 ask — moved from the row''s PQ-17 stored-signer claim to PQ-16 (own-signature-only-exit): the
    old note''s setAuthorization-replaces-the-signer mechanism does not exist (the authorization mapping is compared
    with msg.sender, not with a checked signer); a holder whose account takes real code can never have its claim
    recorded. INFORMATIONAL/liveness; all 14 tokens unclaimed at the block, 0 ETH, latest activity an October 2026
    adminMint. A signature-free claim path exists but needs authorization level 2, and setAuthorization grants level
    2 only to callers already at level 2, so the bootstrap is frozen unless a higher-cleared operator already exists
    (grant events unread; kept as the card''s question with the ''none is known'' wording). Three other addresses
    run this code and are listed on the lane task for the copies wave. Author and refuter agree (47 re-run checks
    including an executed authorization-override call and the October mint''s block); no correction to the draft
    beyond accepting the author''s re-pattern.'
- who: "reader-88"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims check-backed: level>=1 auth gate, recovery compared with ownerOf ('signer not owner' on a live call), no ERC-1271, all 14 claims open; level-2 path is another party's act, none known; path live; no duplicate card."
  claims: "f79c6fbc4a0c97c1312c3d61ef4fe343ca46b35636567bf6b1fb04e0954ff839"
related: []
---

## What happens

An approved operator records a token's claim only with a signature that recovers to the token's owner. No token's claim is recorded yet. A holder's account taking real code stops that signature recovering; a higher-cleared operator could still record the claim, and none is known.

## Evidence

- The claim function recovers the signature and compares it with the token's owner; a valid signature from any other key reverts with "signer not owner" ([code](https://etherscan.io/address/0x4743354ce716a60e643e65f9c48691dd6ab66e5f#code)).
- The collection has 14 tokens, all still unclaimed, and their metadata serves a claimable file; the latest call, in October 2026, minted the 14th ([tx](https://etherscan.io/tx/0x267f5eb817fb591eba1645eddb4aa94999c02c76223eb7d7cfce0984583712cc)).

## Reviewer notes

### Mechanism

The claim-by-signature function (selector 0x25e4be94, args: tokenId, bytes data, bytes32 hash, bytes signature) requires the caller's entry in an authorization mapping (slot 0x0c) to be at least 1, reverting with a custom Unauthorized(address) error otherwise. It requires the token to be minted and its status (slot 0x12, read by claimAvailable) to be 0, and reads ownerOf(tokenId). The verify helper requires the signature bytes to be unused (a used-set keyed on keccak of the signature, slot 0x13) and exactly 65 bytes, checks s against the curve half-order, and calls the ecrecover precompile at address 1 through GAS;STATICCALL, so the call gets all remaining gas; no fixed 3,000-gas amount exists. The recovered address is masked and compared with ownerOf(tokenId); a mismatch reverts with "signer not owner". On a match the token's status becomes 1 and the signature is marked used. A second function (selector 0xb5d08138) records the same claim with no signature, but requires the caller's level to be at least 2; setAuthorization(address,uint256) is itself only callable at level 2 and sets levels up to 2. The signed hash is a plain argument of the call: it binds neither the token id nor the data. At the block the owner holds level 0 and its only power is ownership transfer; the only level found anywhere is 1, on the externally owned account that minted token 14; all 14 tokens sit at status 0, so no claim has ever been recorded.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: A fixed 3,000-gas recovery: the single precompile call site pushes GAS before STATICCALL, so no constant gas amount is set; the study's scan also recorded none.
- Ruled out: An ERC-1271 fallback: the final isValidSignature selector is absent from the runtime code, so a holder's account is never asked and only the raw recovery counts.
- Ruled out: The row's old claim (a stored signer key that setAuthorization replaces): the stored authorization is a per-caller level compared with msg.sender; the recovered address is compared only with the token's owner.
- Ruled out: A direct call the holder could use instead: the signature-free claim needs level 2; live calls from the owner (level 0) and the level-1 operator revert Unauthorized.
- Ruled out: A sender-gas-limit break: the family has no replay in the study's tables, and the only recent call, an adminMint, touches no recovery.
- Ruled out: Other copies: three more addresses run this code; this card covers this address alone.

### Questions

- Which addresses hold authorization level 2 as of the block: only the grant events show it, and this review could not read logs. If none holds it, no one can grant new operators, the signature-free claim path is unreachable, and the level-1 operator is the only submitter of claims.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
