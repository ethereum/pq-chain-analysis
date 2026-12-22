---
id: eurekarabbitmysterybox-9aa62baa-rotate-signer-before-migrating
format: 2
title: Rabbit mystery box mint keys must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints fail once a signing key's account takes real code; the owner can replace either key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9aa62baa781021b32f011733fccae843a5dc0fff'
  name: EurekaRabbitMysteryBox
  code: verified
  code_url: https://etherscan.io/address/0x9aa62baa781021b32f011733fccae843a5dc0fff#code
  copies: 1
  upgradeable: 'no'
  admin: '0x813af18ec8260d6fcd027259929153112be98a34'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Have the owner call setWhiteSigner or setFreeSigner to install a new key before that signer's account takes
  real code.
evidence_level: source
checks:
- id: white
  source: '0x9aa62baa781021b32f011733fccae843a5dc0fff'
  file: contracts/EurekaRabbitMysteryBox.sol
  line: 197
  has: require(_recover(_hash(salt, msg.sender), token) == whiteSigner, "400");
  says: whiteMint accepts a signature only if it recovers to the stored whiteSigner
  for:
  - evidence-1
  - justification
  - what
- id: free
  source: '0x9aa62baa781021b32f011733fccae843a5dc0fff'
  file: contracts/EurekaRabbitMysteryBox.sol
  line: 217
  has: require(_recover(_hash(salt, msg.sender), token) == freeSigner, "400");
  says: freeMint accepts a signature only if it recovers to the stored freeSigner
  for:
  - evidence-2
  - justification
  - what
- id: ecdsa
  source: '0x9aa62baa781021b32f011733fccae843a5dc0fff'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 173
  - 176
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover and an empty result is rejected as invalid
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: set-white
  source: '0x9aa62baa781021b32f011733fccae843a5dc0fff'
  file: contracts/EurekaRabbitMysteryBox.sol
  lines:
  - 134
  - 137
  has: function setWhiteSigner(address newSigner) external onlyOwner {
  says: the owner can replace whiteSigner
  for:
  - action
  - justification
- id: set-free
  source: '0x9aa62baa781021b32f011733fccae843a5dc0fff'
  file: contracts/EurekaRabbitMysteryBox.sol
  lines:
  - 139
  - 142
  has: function setFreeSigner(address newSigner) external onlyOwner {
  says: the owner can replace freeSigner
  for:
  - action
  - justification
- id: owner
  call: '0x9aa62baa781021b32f011733fccae843a5dc0fff'
  fn: owner()(address)
  is: '0x813Af18ec8260D6fCD027259929153112Be98a34'
  says: the owner at the block is this address
  for:
  - action
  - justification
- id: owner-live
  nonce: '0x813af18ec8260d6fcd027259929153112be98a34'
  min: 1
  says: the owner address has sent transactions, so it is a live key
  for:
  - action
  - justification
- id: status
  call: '0x9aa62baa781021b32f011733fccae843a5dc0fff'
  fn: status()(uint8)
  is: '2'
  says: the sale stage is Public (2), not White (1)
  for:
  - what
- id: white-open
  source: '0x9aa62baa781021b32f011733fccae843a5dc0fff'
  file: contracts/EurekaRabbitMysteryBox.sol
  line: 196
  has: require(status == Status.White, "103");
  says: whiteMint requires the White stage
  for:
  - what
- id: free-open
  source: '0x9aa62baa781021b32f011733fccae843a5dc0fff'
  file: contracts/EurekaRabbitMysteryBox.sol
  line: 216
  has: require(TimeUtil.currentTime() >= freeMintStartTime && TimeUtil.currentTime() <= freeMintEndTime, "105");
  says: freeMint requires the current time to be inside the free-mint window
  for:
  - what
- id: free-end
  call: '0x9aa62baa781021b32f011733fccae843a5dc0fff'
  fn: freeMintEndTime()(uint256)
  is: '0'
  says: the free-mint window ends at time 0, so it is closed
  for:
  - what
- id: set-status
  source: '0x9aa62baa781021b32f011733fccae843a5dc0fff'
  file: contracts/EurekaRabbitMysteryBox.sol
  lines:
  - 145
  - 149
  has: function setStatusAndPrice(Status newMintStatus, uint newMintPrice) external onlyOwner {
  says: the owner can set the stage back to White
  for:
  - what
- id: set-time
  source: '0x9aa62baa781021b32f011733fccae843a5dc0fff'
  file: contracts/EurekaRabbitMysteryBox.sol
  lines:
  - 151
  - 154
  has: function setFreeMintTime(uint newStartTime, uint newEndTime) external onlyOwner {
  says: the owner can set a new free-mint window
  for:
  - what
- id: withdraw
  source: '0x9aa62baa781021b32f011733fccae843a5dc0fff'
  file: contracts/EurekaRabbitMysteryBox.sol
  lines:
  - 296
  - 298
  has: function withdrawFunds() external onlyOwner {
  says: the sale's ETH goes to the owner
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9aa62baa781021b32f011733fccae843a5dc0fff'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: white-key
  storage: '0x9aa62baa781021b32f011733fccae843a5dc0fff'
  slot: '0xe'
  is: '0x0000000000000000000000002a89af13e2687908c50b141d096517fb73ded0a0'
  says: whiteSigner is set to this address
  for:
  - notes
- id: free-key
  storage: '0x9aa62baa781021b32f011733fccae843a5dc0fff'
  slot: '0xf'
  is: '0x000000000000000000000000aabccf860eac6f8efc81a4914c0bef55d9a62e4b'
  says: freeSigner is set to this address
  for:
  - notes
- id: white-key-code
  code: '0x2a89af13e2687908c50b141d096517fb73ded0a0'
  is: empty
  says: the white-list key's account has no code today
  for:
  - notes
- id: free-key-code
  code: '0xaabccf860eac6f8efc81a4914c0bef55d9a62e4b'
  is: empty
  says: the free-mint key's account has no code today
  for:
  - notes
- id: owner-code
  code: '0x813af18ec8260d6fcd027259929153112be98a34'
  is: empty
  says: the owner's account has no code, so it signs and sends its own transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9aa62baa, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Rabbit mystery box mint keys must be replaced before moving to real code. Signed mints compare the
    recovered signer with a stored white-list key or free-mint key. If a key''s account takes real code, its signatures
    stop working; an EIP-7702 delegation still works. Both signed mints are closed now; the owner can reopen them.
    Have the owner call setWhiteSigner or setFreeSigner to install a new key before that signer''s account takes
    INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule): whose set
    to null (no check shows whose money it is).'
related: []
---

## What happens

Signed mints compare the recovered signer with a stored white-list key or free-mint key. If a key's account takes real code, its signatures stop working; an EIP-7702 delegation still works. Both signed mints are closed now; the owner can reopen them.

## Evidence

- [whiteMint](https://etherscan.io/address/0x9aa62baa781021b32f011733fccae843a5dc0fff#code) requires the recovered signer to equal whiteSigner.
- [freeMint](https://etherscan.io/address/0x9aa62baa781021b32f011733fccae843a5dc0fff#code) requires the recovered signer to equal freeSigner.

## Reviewer notes

### Mechanism

whiteMint (line 197) and freeMint (line 217) recover the signature over keccak256(salt, this contract, caller) with OpenZeppelin ECDSA (_recover, lines 303-305) and compare the result with whiteSigner / freeSigner. ECDSA.tryRecover calls ecrecover and reports InvalidSignature when it returns address(0); recover then reverts. There is no ERC-1271 branch. Under EIP-8151 an account with real code recovers nothing, so a signer that moved to real code would fail every mint. Only setWhiteSigner and setFreeSigner (onlyOwner) replace the keys. At the block whiteSigner (slot 14) and freeSigner (slot 15) are accounts without code and nonce 0; the owner is an account without code with nonce 42. status is Public, so whiteMint reverts at its status check; freeMintStartTime and freeMintEndTime are 0, so freeMint reverts at its time check. setStatusAndPrice and setFreeMintTime (onlyOwner) reopen them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: _recover (lines 303-305) only calls ECDSA recover.
- Ruled out: a second path that replaces a key without the owner: only setWhiteSigner and setFreeSigner write the keys (lines 134-142).
- Ruled out: an owner that cannot act: the owner is an account without code that has sent 42 transactions.
- Ruled out: an unsigned route to the same mints: the owner's airdropGiveaway functions mint without a signature (lines 229-276), and public mint needs none; neither uses the keys.
- Ruled out: a copy of this code elsewhere: the dossier lists none; the contract is not a proxy and holds no ETH.
- Ruled out: a replay or recovery trace showing a failure under EIP-8151: none exists for this address; the dossier shows no recoveries in the 90 days to the block, so nothing breaks unless a signer migrates.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
