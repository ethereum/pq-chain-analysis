---
id: validatorregistry-2-d7825f22-entry-by-own-signature-only
format: 2
title: A Chronicle validator whose key's account takes real code cannot be registered
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the authorized account sends and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7825f22d61e09fffdf49213051044e57e1d0b8d'
  name: ValidatorRegistry_2
  project: chronicle
  code: verified
  code_url: https://etherscan.io/address/0xd7825f22d61e09fffdf49213051044e57e1d0b8d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: 'Lift each new validator before its key''s account takes real code; never drop one whose key''s account
  has real code: it cannot return.'
evidence_level: source
checks:
- id: toaddr
  source: '0xd7825f22d61e09fffdf49213051044e57e1d0b8d'
  file: src/ValidatorRegistry.sol
  line: 146
  has: address validator = pubKey.toAddress();
  says: the validator address is derived from the submitted public key
  for:
  - evidence-1
  - what
- id: recover
  source: '0xd7825f22d61e09fffdf49213051044e57e1d0b8d'
  file: src/ValidatorRegistry.sol
  lines:
  - 157
  - 162
  has: address signer = ecrecover(
  says: the registration signature over the key is recovered with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xd7825f22d61e09fffdf49213051044e57e1d0b8d'
  file: src/ValidatorRegistry.sol
  line: 163
  has: require(validator == signer);
  says: the recovered address must equal the key's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: store
  source: '0xd7825f22d61e09fffdf49213051044e57e1d0b8d'
  file: src/ValidatorRegistry.sol
  line: 171
  has: _validators[validatorId] = validator;
  says: only after the match is the validator stored
  for:
  - what
- id: auth
  source: '0xd7825f22d61e09fffdf49213051044e57e1d0b8d'
  file: src/ValidatorRegistry.sol
  line: 112
  has: ) external auth {
  says: lift is restricted to authorized accounts
  for:
  - evidence-2
  - justification
  - what
- id: drop
  source: '0xd7825f22d61e09fffdf49213051044e57e1d0b8d'
  file: src/ValidatorRegistry.sol
  lines:
  - 176
  - 181
  has: delete _validators[validatorId];
  says: drop deletes a listed validator, which can return only through a new lift
  for:
  - action
- id: project
  source: '0xd7825f22d61e09fffdf49213051044e57e1d0b8d'
  file: src/ValidatorRegistry.sol
  line: 15
  has: Single source of truth for all of Chronicle Protocol's validators
  says: the verified source names Chronicle Protocol
  for:
  - project
- id: lift-guard
  call: '0xd7825f22d61e09fffdf49213051044e57e1d0b8d'
  data: '0x0760861b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x4a0bfec10000000000000000000000000000000000000000000000000000000000000001'
  says: a caller that is not authorized gets NotAuthorized from lift
  for:
  - evidence-2
  - what
  - justification

- id: lift-ok
  call: '0xd7825f22d61e09fffdf49213051044e57e1d0b8d'
  data: '0x0760861b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798483ada7726a3c4655da4fbfc0e1108a8fd17b448a68554199c47d08ffb10d4b8000000000000000000000000000000000000000000000000000000000000001c1042861cf92347a404d9cc056392405eff728e3841e3ec222b9a57a06d315bf20d04b49ff4b34792ae62e6f952de5799e290b8bad82876f3af31f44ddf20bf62'
  from: '0xcb9b31f221d8c91316f1ad0bf54e37a1fef8b8ab'
  reverts: false
  says: an authorized account lifts a test key (private key 1) with that key's own registration signature
  for:
  - action
  - what
  - justification

- id: lift-badsig
  call: '0xd7825f22d61e09fffdf49213051044e57e1d0b8d'
  data: '0x0760861b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798483ada7726a3c4655da4fbfc0e1108a8fd17b448a68554199c47d08ffb10d4b8000000000000000000000000000000000000000000000000000000000000001b128e7aee7adc6c61a574e24477cc968e0ff6aa72c5e688d9b8b43819b82d76346c1af42edf12c21377cea2de199e37619848389b9a77b67f9d631953b7513cc3'
  from: '0xcb9b31f221d8c91316f1ad0bf54e37a1fef8b8ab'
  reverts: true
  says: the same key with a signature made by another key is refused, even from an authorized account
  for:
  - what
- id: authed
  call: '0xd7825f22d61e09fffdf49213051044e57e1d0b8d'
  fn: authed()(address[])
  is:
  - '0xcb9b31f221d8c91316f1ad0bf54e37a1fef8b8ab'
  - '0xc9b1a44c0152ef9f0e553d211b0e57c18dd0ef6d'
  - '0x7f322d27f904b80af76e118211b8641469eb59a1'
  - '0x8044799d3c33cd49575083c29308eb6dc8baecff'
  says: the four accounts that can send lift at the block
  for:
  - evidence-2
  - justification
- id: a1
  code: '0xcb9b31f221d8c91316f1ad0bf54e37a1fef8b8ab'
  is: empty
  says: the first authorized account holds no code
  for:
  - evidence-2
- id: a2
  code: '0xc9b1a44c0152ef9f0e553d211b0e57c18dd0ef6d'
  is: empty
  says: the second authorized account holds no code
  for:
  - evidence-2
- id: a3
  code: '0x7f322d27f904b80af76e118211b8641469eb59a1'
  is: empty
  says: the third authorized account holds no code
  for:
  - evidence-2
- id: a4
  code: '0x8044799d3c33cd49575083c29308eb6dc8baecff'
  is: empty
  says: the fourth authorized account holds no code
  for:
  - evidence-2
- id: in-use
  call: '0xd7825f22d61e09fffdf49213051044e57e1d0b8d'
  fn: validators(address)(bool)
  args:
  - '0x8afbd9c3d794ed8df903b3468f4c4ea85be953fb'
  is: true
  says: a validator is listed in the registry at the block
  for:
  - evidence-2
  - what
- id: count
  call: '0xd7825f22d61e09fffdf49213051044e57e1d0b8d'
  fn: validators()(address[])
  is:
  - '0x15e6e59f95000e5039cbff5f23fda9c03d971f66'
  - '0x16655369eb59f3e1cafbcfac6d3dd4001328f747'
  - '0x1dcb8ccc022938e102814f1a299c7ae48a8baaf6'
  - '0x4b0e327c08e23dd08cb87ec994915a5375619aa2'
  - '0x60da93d9903cb7d3ed450d4f81d402f7c4f71dd9'
  - '0x71ecff5261baa115dcb1d9335c88678324b8a987'
  - '0x77eb6cf8d732fe4d92c427fcdd83142db3b742f7'
  - '0x8afbd9c3d794ed8df903b3468f4c4ea85be953fb'
  - '0x8de9c5f1ac1d4d02bbfc25fd178f5daa4d5b26dc'
  - '0x8ff6a38a1cd6a42caac45f08eb0c802253f68dfd'
  - '0x91242198ed62f9255f2048935d6afb0c2302d147'
  - '0x950d6400238cf4af4f55020d61c201e905631356'
  - '0xa580bbcb1cee2bcec4de2ea870d20a12a964819e'
  - '0xa8eb82456ed9bae55841529888cde9152468635a'
  - '0xac8519b3495d8a3e3e44c041521cf7ac3f8f63b3'
  - '0xba0bdd0a0894268a4f42572e00e13ac185e0b779'
  - '0xc9508e9e3ccf319f5333a5b8c825418abec688ba'
  - '0xcef2c86e638701554c44400e751c647e8c6064c2'
  - '0xcfc62b2269521e3212ce1b6670cae6f0e34e8bf3'
  - '0xd72ba9402e9f3ff01959d6c841ddd13615ffff42'
  - '0xd94bbe83b4a68940839cd151478852d16b3ef891'
  - '0xda1d2961da837891f43235fddf66bad26f41368b'
  - '0xe6367a7da2b20ecb94a25ef06f3b551bab2682e6'
  - '0xfa6eb665e067759adde03a8e6bd259adbd1d70c9'
  - '0xfbaf3a7eb4ec2962bd1847687e56aaee855f5d00'
  says: 25 validators are listed at the block
  for:
  - evidence-2
- id: erc1271
  bytecode: '0xd7825f22d61e09fffdf49213051044e57e1d0b8d'
  has: '0x1626ba7e'
  absent: true
  says: the registry has no ERC-1271 call for a key whose account has code
  for:
  - notes
- id: msg
  source: '0xd7825f22d61e09fffdf49213051044e57e1d0b8d'
  file: src/ValidatorRegistry.sol
  lines:
  - 66
  - 70
  has: keccak256(abi.encodePacked(_CONTEXT, pubKey.x, pubKey.y))
  says: the signed message is a fixed context string and the key only, with no nonce, so an old signature lifts
    again
  for:
  - action
- id: lift-line
  source: '0xd7825f22d61e09fffdf49213051044e57e1d0b8d'
  file: src/ValidatorRegistry.sol
  lines:
  - 165
  - 173
  has: _validators[validatorId] = validator;
  says: lift stores the validator and pays the authorized sender nothing
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d7825f22, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: the registration message has no nonce, so a dropped validator needs no new signature;
    the card should say: lift every new validator before its key''s account takes real code, and do not drop a validator
    whose key''s account has real code, since it can never be lifted again (the card was edited after this answer)'
- who: reader-188, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Chronicle ValidatorRegistry adds a validator only when the key''s own ECDSA signature recovers to
    its address (lines 146-163; no ERC-1271, no self-registration), and only the registry''s four authorized accounts
    send lift; the 25 listed validators stay. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under
    the lead''s interim rule (15:00 UTC on #209): the key''s holder loses and an authorized account sends the checking
    call. Corrected after the refuter: the signed message has no nonce (lines 66-70, check msg), so an old signature
    lifts a dropped validator again; the action and mechanism now say to lift new validators before their key''s
    account takes real code and not to drop one whose key''s account has real code.'
- who: "reader-188"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. Chronicle ValidatorRegistry adds a validator only when the key's own ECDSA signature recovers to its address (lines 146-163; no ERC-1271, no self-registration), and only the registry's four authorized accounts send lift; the 25 listed validators stay. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the key's holder loses and an authorized account sends the checking call. Corrected after the refuter: the signed message has no nonce (lines 66-70, check msg), so an old signature lifts a dropped validator again; the action and mechanism now say to lift new validators before their key's account takes real code and not to drop one whose key's account has real code."
  claims: "4eaf5911808a18c8e819a37108897ff5eb047b17d9fe62e03192e3a957ee632b"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the authorized account sends and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "4504d296d99bd2c15f34667b2ab8f7fc874174ea2faba9423d743d73ad7960ac"
related: []
---

## What happens

The registry adds a Chronicle validator only when one of its authorized accounts submits the validator's key with a signature that recovers to that key's address. The authorized account earns nothing, so the validator cannot vouch. Listed validators stay.

## Evidence

- [The registry's code](https://etherscan.io/address/0xd7825f22d61e09fffdf49213051044e57e1d0b8d#code) requires the address recovered from the signature to equal the address of the submitted key.
- [lift](https://etherscan.io/address/0xd7825f22d61e09fffdf49213051044e57e1d0b8d#code) is open only to authorized accounts; four accounts without code hold that right, and 25 validators are listed.

## Reviewer notes

### Mechanism

lift(pubKey, sig) and its batch form are behind the auth modifier, which reverts NotAuthorized for a caller not in _wards. _lift derives the validator address as keccak256(x, y) of the public key, checks the point is on secp256k1, then recovers the Ethereum-signed hash of keccak256('Chronicle Validator Registration V2', x, y) with ecrecover and requires the result to equal that address (lines 146-163). On success it stores the validator in the slot of its address's top byte. Under EIP-8151 a recovery of an address that holds real code returns nothing, so a validator whose key's account takes real code cannot be lifted; an EIP-7702 delegation still recovers. An authorized account sends the call and earns nothing (lift stores the validator and pays the authorized sender nothing (checks auth, lift-ok, lift-line)); under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays. Lifted validators are only read afterwards (validators()), never re-checked, so they stay. drop removes a validator by id; a return needs a new lift, which can reuse the old signature (the message has no nonce, lines 66-70) but fails once the key's account has real code. Simulated at the block: a lift from an authorized account with the key of private key 1 and its valid signature passes; the same key with a signature by another key reverts; a caller that is not authorized gets NotAuthorized.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a key whose account has code: the runtime code has no isValidSignature selector, and _lift has one ecrecover and one compare.
- Ruled out: A direct registration by the validator itself: _validators is written only in _lift, behind auth, and always needs the signature.
- Ruled out: A fixed gas amount: the recovery is Solidity's ecrecover, which forwards the available gas, so the higher price does not break it by itself.
- Ruled out: A signature re-checked later: the signature is checked once in the lift that uses it; listed validators are never re-verified.
- Ruled out: Listed validators already broken: none of the 25 listed validator addresses holds code at the block.
- Ruled out: Copies: the dossier lists no other address running this code.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender is a set party that earns nothing; stays no-vouch.
