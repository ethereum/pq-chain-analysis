---
id: kumo-9d7ad8b4-rotate-signer-before-migrating
format: 2
title: Kumo validators must rotate their signing keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the validators take real code, miners can''t mint the points they earned or make one vouch; nothing replaces them.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab'
  name: Kumo
  code: verified
  code_url: https://etherscan.io/address/0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Tell validators to add a replacement key with addValidator before moving their accounts to real code.
evidence_level: source
checks:
- id: withdraw-recover
  source: '0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab'
  file: contracts/Kumo.sol
  lines:
  - 31
  - 32
  has: address validator = ECDSA.recover(message, signature);
  says: withdraw builds the miner's points message and recovers its signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: withdraw-validator
  source: '0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab'
  file: contracts/Kumo.sol
  line: 33
  has: require(validators[validator] > 0,"invalid signature");
  says: the recovered signer must be a registered validator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-mint
  source: '0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab'
  file: contracts/Kumo.sol
  has: kumoAmount = (reserveOutKumo * pointsIn) / (reserveInPoints + pointsIn);
  says: a valid validator signature mints KUMO on the reserve curve
  line: 56
  for:
  - what
- id: add-validator
  source: '0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab'
  file: contracts/Kumo.sol
  lines:
  - 67
  - 74
  has: require(validators[signer] > 0,"invalid signature");
  says: addValidator requires a signature from a registered validator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-validator-set
  source: '0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab'
  file: contracts/Kumo.sol
  line: 76
  has: validators[validator] = block.timestamp;
  says: addValidator records the new validator key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove-validator
  source: '0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab'
  file: contracts/Kumo.sol
  lines:
  - 79
  - 88
  has: require(validators[signer] < validators[validator],"seniority error");
  says: removeValidator needs a validator registered earlier than the one it removes and clears the key
  for:
  - evidence-2
- id: genesis-source
  source: '0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab'
  file: contracts/Kumo.sol
  line: 20
  has: validators[0x362DDcc157804063b89C9D80a90a4b31DB318F99] = block.timestamp;
  says: the constructor registers the genesis validator
  for:
  - evidence-3
- id: genesis-set
  storage: '0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab'
  slot: '0x873852708766e1c89cae883ef904b68048def26712441b3e2c174371f384ff29'
  is: 1735411751
  says: the genesis validator's entry is still set at the block
  for:
  - evidence-3
- id: ecdsa
  source: '0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab'
  file: ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile directly
  for:
  - what
- id: no-1271
  selector: '0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry point
  for:
  - notes
- id: no-1271-legacy
  selector: '0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 entry point
  for:
  - notes
- id: total-supply
  call: '0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab'
  fn: totalSupply()(uint256)
  is: '4102147339405463690988457'
  says: the token has about 4.1 million KUMO in supply at the block
  for:
  - evidence-3
- id: balance-1
  call: '0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab'
  fn: balanceOf(address)(uint256)
  args:
  - '0x862Dee63bfDd50261cdaC7Df979138F6388AD8Be'
  is: '1000000000000000000000000'
  says: the first account minted at deployment still holds 1 million KUMO
  for:
  - notes
- id: balance-2
  call: '0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbA67DC089B8E3c2a450ff7b20E6B6D30f8714C12'
  is: '1000000000000000000000000'
  says: the second account minted at deployment still holds 1 million KUMO
  for:
  - notes
- id: balance-3
  call: '0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1fbf441726A76f6Ca20C6145f04643c673463eeE'
  is: '1000000000000000000000000'
  says: the third account minted at deployment still holds 1 million KUMO
  for:
  - notes
- id: reserve-in
  call: '0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab'
  fn: reserveInPoints()(uint256)
  is: '1011144300000'
  says: reserveInPoints is above its initial value, so withdraw has run
  for:
  - notes
- id: reserve-out
  call: '0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab'
  fn: reserveOutKumo()(uint256)
  is: '98897852660594536309011543'
  says: reserveOutKumo is below its initial value, so withdraw has run
  for:
  - notes
- id: reserve-in-init
  source: '0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab'
  file: contracts/Kumo.sol
  line: 12
  has: uint256 public reserveInPoints = 100 * 10**10;
  says: reserveInPoints starts at 100 billion points
  for:
  - notes
- id: reserve-out-init
  source: '0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab'
  file: contracts/Kumo.sol
  line: 13
  has: uint256 public reserveOutKumo = 100 * 10**6 * 10**decimals()
  says: reserveOutKumo starts at 100 million KUMO
  for:
  - notes
- id: initial-mints
  source: '0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab'
  file: contracts/Kumo.sol
  lines:
  - 16
  - 18
  has: _mint(0x862Dee63bfDd50261cdaC7Df979138F6388AD8Be,1*10**6*10**decimals());
  says: the constructor mints 1 million KUMO to each of three accounts
  for:
  - notes
- id: permit-recover
  source: '0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab'
  file: ERC20Permit.sol
  lines:
  - 61
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the holder's ECDSA signature and sets the allowance
  for:
  - notes
- id: approve
  source: '0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab'
  file: ERC20.sol
  lines:
  - 127
  - 131
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance directly
  for:
  - notes
- id: "who-sends"
  source: "0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab"
  file: "Kumo.sol"
  lines: [23, 25]
  has: "function withdraw( address miner, uint256 points, uint256 start, uint256 end, bytes memory signature)"
  says: "withdraw has no gate on its sender: anyone brings the validator's signature"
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
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-9d7ad8b4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-121, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Kumo''s withdraw recovers a registered validator from a signature over (miner, points, start,
    end) (Kumo.sol lines 31-33) and mints KUMO on the reserve curve (line 56); addValidator adds a validator key
    when a registered validator signs (lines 67-77) and removeValidator needs an earlier-registered signer (lines
    79-90). The constructor registered genesis validator 0x362DDcc157804063b89C9D80a90a4b31DB318F99 (line 20), whose
    entry is still set at the block (timestamp 1,735,411,751). Under EIP-8151 a validator whose account takes real
    code stops recovering, so its withdraw, addValidator and removeValidator signatures fail; a current validator
    can add a replacement key with addValidator before migrating. Migration notice, PQ-17, INFORMATIONAL (the row''s
    old signed-shortcut issue and LOW are replaced); the permit/approve path is a separate notice. The refuter agreed
    without objection. Reader correction: the withdraw-mint check now cites the reserve-curve formula at line 56.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and checks settle it: withdraw recovers a registered validator from the signed points message, addValidator adds a replacement key, and the genesis validator is still set at the block."
  claims: "c7dd9e1ed16520e6e80a602c7c6df97320f702c151c2024411350b27e51e55ed"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A refused mint on a validator signature; holders keep their tokens and the contract holds no deposits. Only validators' own signed addValidator replaces a key (checked), so third-party holds."
  claims: "b66fc6f03a21b976853edf83e7860565e8197dd38acba7927cf0658299c676d3"
related: []
---

## What happens

Kumo mints KUMO to a miner when a registered validator signs the miner's points. A validator whose account takes real code stops counting, and only validators sign new ones in; if all move, no miner can mint, and miners can't make one vouch. Holders keep their tokens. A 7702 delegation works.

## Evidence

- [withdraw](https://etherscan.io/address/0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab#code) recovers the signer with ECDSA and requires the recovered address to be a registered validator.
- The [verified source](https://etherscan.io/address/0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab#code) lets a registered validator add a validator key with addValidator and remove one registered later.
- [The token](https://etherscan.io/address/0x9d7ad8b4f0100f51a66738800b8bbe4d45bd89ab#readContract) has about 4.1 million KUMO in supply, and the genesis validator is still registered.

## Reviewer notes

### Mechanism

Kumo is an ERC-20 token with a custom mint. withdraw(miner, points, start, end, signature) (Kumo.sol, lines 23-65) hashes the miner, points, start and end with the eth_sign prefix (line 31), recovers the signer with ECDSA.recover (line 32) and requires validators[validator] > 0 (line 33). It computes kumoAmount from the reserve curve (lines 56-59), stores lastBlock and redeemedPoints for the miner (lines 61-62) and mints KUMO (line 64). addValidator (lines 67-77) adds a validator when a registered validator signs keccak256(abi.encodePacked(validator, 1)); removeValidator (lines 79-90) clears a validator when a validator with an earlier registration timestamp signs command 2. ECDSA.recover calls the ecrecover precompile directly (ECDSA.sol line 148), with no fixed gas amount and no ERC-1271 path. The constructor registers the genesis validator 0x362DDcc157804063b89C9D80a90a4b31DB318F99 (line 20); its mapping entry is still set at the block (timestamp 1,735,411,751). Under EIP-8151 a validator whose account takes real code stops recovering, so its withdraw, addValidator and removeValidator signatures fail; a current validator can add a replacement key with addValidator before migrating. withdraw has no gate on its sender; the miner loses the mint. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). 

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount or a sender-gas failure: ECDSA.recover calls ecrecover directly (ECDSA.sol line 148); the dossier has no scan, use or replay leads and no transaction fails under the change.
- Ruled out: an ERC-1271 path for a validator with real code: no isValidSignature selector is in the bytecode, and the code calls ECDSA.recover directly (Kumo.sol lines 32, 71, 83).
- Ruled out: a direct call for a validator to do the same act: withdraw, addValidator and removeValidator each recover a registered validator's signature and have no msg.sender alternative.
- Ruled out: the contract is in use, not an idle copy: totalSupply is 4,102,147.34 KUMO, above the 3,000,000 minted in the constructor, and reserveOutKumo has fallen from its initial 100,000,000 KUMO while reserveInPoints has risen from 1,000,000,000,000 points, so withdraw has minted about 1.1 million KUMO; the dossier lists no other copy.
- Ruled out: the genesis validator cannot remove itself: removeValidator needs a signer registered earlier (validators[signer] < validators[validator], line 86); it can add a replacement key with addValidator before migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: someone other than the signer loses and can't make it vouch (#6011).
