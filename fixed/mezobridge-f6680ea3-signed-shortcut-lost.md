---
id: mezobridge-f6680ea3-signed-shortcut-lost
format: 2
title: Mezo bridge validators lose batch signing once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A validator with real code loses only its batch signature; it still attests by its own call and can
  be replaced.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c'
  name: MezoBridge
  code: verified
  code_url: https://etherscan.io/address/0x58d28da13cb18d1560d3eb0f992d58a1d773a625#code
  proxy_of: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  copies: 1
  upgradeable: 'yes'
  admin: '0xef619b73f424506b8ada0e05c2935ab36ec096a2'
value:
  usd: 6654767
  whose: users
  basis: held
activity: {}
impact: liveness
action: Have a validator attest by attestBridgeOut, or have the owner Safe replace it, before its account moves
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  file: contracts/MezoBridge.sol
  lines:
  - 483
  - 487
  has: address signer = digest.recover(signature);
  says: each signature in a batch is recovered with ECDSA and must be a stored validator, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  file: contracts/MezoBridge.sol
  line: 465
  has: if (signaturesCount != attestationThreshold()) {
  says: a batch must carry exactly the threshold number of signatures
  for:
  - evidence-1
  - what
- id: sorted
  source: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  file: contracts/MezoBridge.sol
  lines:
  - 493
  - 496
  has: bool sorted = uint160(signer) > uint160(previousSigner);
  says: the signers in a batch must be distinct
  for:
  - notes
- id: thresh-src
  source: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  file: contracts/MezoBridge.sol
  line: 528
  has: return ((2 * bridgeValidators.length) / 3) + 1;
  says: the threshold is two thirds of the validators plus one
  for:
  - what
- id: digest
  source: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  file: contracts/MezoBridge.sol
  line: 472
  has: bytes32 digest = keccak256(abi.encode(block.chainid, entry))
  says: validators sign the withdrawal entry with this chain's id
  for:
  - notes
- id: batch-pay
  source: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  file: contracts/MezoBridge.sol
  lines:
  - 518
  - 520
  has: _withdraw(entry);
  says: a valid batch marks the entry confirmed and pays it out
  for:
  - what
- id: direct
  source: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  file: contracts/MezoBridge.sol
  lines:
  - 366
  - 370
  has: uint8 validatorID = bridgeValidatorIDs[msg.sender];
  says: attestBridgeOut accepts a caller that is a stored validator, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-key
  source: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  file: contracts/MezoBridge.sol
  line: 372
  has: bytes32 attestationKey = keccak256(abi.encode(entry));
  says: a direct attestation is recorded against the same withdrawal entry
  for:
  - evidence-2
  - justification
- id: direct-pay
  source: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  file: contracts/MezoBridge.sol
  lines:
  - 402
  - 424
  has: _withdraw(entry);
  says: once the threshold of direct attestations is reached, the entry is confirmed and paid out the same way
  for:
  - evidence-2
  - justification
  - what
- id: removal-gate
  source: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  file: contracts/MezoBridge.sol
  line: 378
  has: if (bitmap == 0 && bridgeValidatorRemovalMode) {
  says: while the owner's validator-removal mode is on, a new entry cannot be attested directly
  for:
  - notes
- id: removal-off
  call: '0xf6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c'
  fn: bridgeValidatorRemovalMode()(bool)
  is: false
  says: validator-removal mode is off at the block
  for:
  - notes
- id: vcount
  call: '0xf6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c'
  fn: bridgeValidatorsCount()(uint256)
  is: 10
  says: the bridge has 10 validators
  for:
  - what
- id: threshold
  call: '0xf6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c'
  fn: attestationThreshold()(uint256)
  is: 7
  says: 7 attestations confirm a withdrawal
  for:
  - evidence-1
  - what
- id: direct-v1
  call: '0xf6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c'
  fn: attestBridgeOut((uint256,bytes,address,uint256,uint8))()
  args:
  - - 999999999
    - '0x1111111111111111111111111111111111111111'
    - '0x18084fbA666a33d37592fA2633fD49a74DD93a88'
    - 1000000000000000000
    - 0
  from: '0x148C5B29CeA37000B8B8fE0E48382d18B1cf522C'
  is: ''
  says: validator 0x148c...522c can attest by its own call at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-v10
  call: '0xf6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c'
  fn: attestBridgeOut((uint256,bytes,address,uint256,uint8))()
  args:
  - - 999999999
    - '0x1111111111111111111111111111111111111111'
    - '0x18084fbA666a33d37592fA2633fD49a74DD93a88'
    - 1000000000000000000
    - 0
  from: '0x274642B8a3A06c98459c218C43d3D3bFFF779674'
  is: ''
  says: validator 0x2746...9674 can attest by its own call at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-other
  call: '0xf6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c'
  fn: attestBridgeOut((uint256,bytes,address,uint256,uint8))()
  args:
  - - 999999999
    - '0x1111111111111111111111111111111111111111'
    - '0x18084fbA666a33d37592fA2633fD49a74DD93a88'
    - 1000000000000000000
    - 0
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: a caller that is not a validator cannot attest
  for:
  - evidence-2
- id: add
  source: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  file: contracts/MezoBridge.sol
  line: 757
  has: function addBridgeValidator(address validator) external onlyOwner {
  says: the owner adds a validator
  for:
  - action
  - evidence-3
  - justification
- id: enable
  source: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  file: contracts/MezoBridge.sol
  line: 778
  has: function enableBridgeValidatorRemovalMode() external onlyOwner {
  says: the owner turns on removal mode
  for:
  - action
- id: remove
  source: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  file: contracts/MezoBridge.sol
  lines:
  - 795
  - 817
  has: function removeBridgeValidator(address validator) external onlyOwner {
  says: the owner removes a validator while removal mode is on
  for:
  - action
  - evidence-3
  - justification
- id: owner
  call: '0xf6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c'
  fn: owner()(address)
  is: '0x98D8899c3030741925BE630C710A98B57F397C7a'
  says: the bridge's owner is the Safe 0x98d8...7c7a
  for:
  - action
  - evidence-3
  - justification
- id: add-safe
  call: '0xf6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c'
  fn: addBridgeValidator(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x98D8899c3030741925BE630C710A98B57F397C7a'
  is: ''
  says: the owner Safe can add a validator at the block
  for:
  - action
  - evidence-3
  - justification
- id: enable-safe
  call: '0xf6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c'
  fn: enableBridgeValidatorRemovalMode()()
  from: '0x98D8899c3030741925BE630C710A98B57F397C7a'
  is: ''
  says: the owner Safe can turn on removal mode at the block
  for:
  - action
  - justification
- id: add-validator
  call: '0xf6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c'
  fn: addBridgeValidator(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x148C5B29CeA37000B8B8fE0E48382d18B1cf522C'
  reverts: true
  says: a validator cannot change the set itself
  for:
  - evidence-3
- id: safe-threshold
  call: '0x98d8899c3030741925be630c710a98b57f397c7a'
  fn: getThreshold()(uint256)
  is: 4
  says: the owner Safe needs 4 owner approvals
  for:
  - evidence-3
- id: safe-owners
  storage: '0x98d8899c3030741925be630c710a98b57f397c7a'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000003'
  is: '0x0000000000000000000000000000000000000000000000000000000000000007'
  says: the owner Safe has 7 owners (ownerCount, slot 3)
  for:
  - evidence-3
- id: tbtc
  call: '0x18084fba666a33d37592fa2633fd49a74dd93a88'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c'
  is: 99826362662183183011
  says: the bridge holds 99.83 tBTC
  for:
  - whose
- id: deposit-tbtc
  source: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  file: contracts/BitcoinBridge.sol
  line: 280
  has: IERC20(_tbtcToken).safeTransferFrom(msg.sender, address(this), amount);
  says: tBTC is held here when a user bridges it to Mezo
  for:
  - whose
- id: deposit-erc20
  source: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  file: contracts/ERC20Bridge.sol
  line: 213
  has: IERC20(ERC20Token).safeTransferFrom(msg.sender, address(this), amount);
  says: other tokens are held here when a user bridges them to Mezo
  for:
  - whose
- id: sequence
  call: '0xf6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c'
  fn: sequence()(uint256)
  is: 35882
  says: 35,882 bridging requests have been made through this bridge
  for:
  - notes
- id: no1271
  bytecode: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 magic value
  for:
  - evidence-1
- id: nolegacy
  bytecode: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy ERC-1271 magic value
  for:
  - evidence-1
- id: ecrecover
  source: '0x58d28da13cb18d1560d3eb0f992d58a1d773a625'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover, which forwards all gas
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: code-v1
  code: '0x148c5b29cea37000b8b8fe0e48382d18b1cf522c'
  is: empty
  says: validator 0x148c...522c has no code
  for:
  - notes
- id: code-v2
  code: '0x1abd621cd9d76663991c46230e712a96265ba6f4'
  is: empty
  says: validator 0x1abd...a6f4 has no code
  for:
  - notes
- id: code-v3
  code: '0xd056656123bea72fe9139bac0539b8f53d850247'
  is: empty
  says: validator 0xd056...0247 has no code
  for:
  - notes
- id: code-v4
  code: '0x5c3c57f3bdac5c81f7e272d364e66c66284d40cc'
  is: empty
  says: validator 0x5c3c...40cc has no code
  for:
  - notes
- id: code-v5
  code: '0x49956c1b40e5a6d30f1a354bd76e8ece4cbcbe13'
  is: empty
  says: validator 0x4995...be13 has no code
  for:
  - notes
- id: code-v6
  code: '0x4f54ed6523efc24c8d7d083a290b0c06ba24e911'
  is: empty
  says: validator 0x4f54...e911 has no code
  for:
  - notes
- id: code-v7
  code: '0xd7fb1de0a4c2ffe5474e003656302a3f3a388a8a'
  is: empty
  says: validator 0xd7fb...8a8a has no code
  for:
  - notes
- id: code-v8
  code: '0xd6234339cf3b6dd0b00c8a76c526a24488cb57dc'
  is: empty
  says: validator 0xd623...57dc has no code
  for:
  - notes
- id: code-v9
  code: '0xdd442f7a14a8a9b170e46aa2734a5d551ab60595'
  is: empty
  says: validator 0xdd44...0595 has no code
  for:
  - notes
- id: code-v10
  code: '0x274642b8a3a06c98459c218c43d3d3bfff779674'
  is: empty
  says: validator 0x2746...9674 has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f6680ea3, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Row added in this review: MezoBridge proxy in use (Threshold; implementation 0x58d2...a625; 10 EOA
    validators, threshold 7; owner Safe 0x98d8...7c7a, 4 of 7). Moved from rotate-signer-before-migrating to signed-shortcut-lost,
    PQ-19, INFORMATIONAL: a validator whose account takes real code loses only attestBridgeOutWithSignatures; attestBridgeOut
    records its own call against the same entry and at 7 confirms and pays out through the same _withdraw (validator-only
    caller check; the batch has no caller check, so the signature gates no one else''s act). Removal mode, which
    the owner Safe can turn on, blocks direct attestations of new entries; it is off at the block. Value is the
    tool''s .65M for this address (99.83 tBTC confirmed on chain): users'' funds. Refuter agreed with no objection;
    reader read the sheet.'
related: []
---

## What happens

The bridge pays a withdrawal from Mezo once 7 of its 10 validators attest it, each by its own call or together by 7 ECDSA signatures in one call. A validator whose account takes real code drops out of signed batches but still attests by its own call; an EIP-7702 delegation keeps working.

## Evidence

- [attestBridgeOutWithSignatures](https://etherscan.io/address/0x58d28da13cb18d1560d3eb0f992d58a1d773a625#code) needs exactly 7 signatures, each recovered by ECDSA to a stored validator.
- [attestBridgeOut](https://etherscan.io/address/0x58d28da13cb18d1560d3eb0f992d58a1d773a625#code) records a validator's own call for the same entry; at 7 it pays out the same way.
- [addBridgeValidator](https://etherscan.io/address/0x58d28da13cb18d1560d3eb0f992d58a1d773a625#code) and removeBridgeValidator are callable by the owner, a 4-of-7 Safe.

## Reviewer notes

### Mechanism

attestBridgeOutWithSignatures (lines 451-521), callable by anyone, validates the entry, requires exactly attestationThreshold() signatures (7 of the 10 stored validators, line 528), recovers each over keccak256(chainid, entry) as a personal-sign message with OpenZeppelin ECDSA (Solidity ecrecover, all gas), reverts unless each is a stored validator in strictly increasing order, then marks the entry confirmed and pays it out (_withdraw). attestBridgeOut (363-425) is the same attestation by a direct call: a caller that is a stored validator sets its bit in a bitmap keyed by keccak256(entry); at the threshold it validates the entry, marks it confirmed and calls the same _withdraw. The two paths do not mix: a batch ignores the bitmap. Direct attestation of a new entry is blocked only while the owner's validator-removal mode is on (line 378); it is off at the block. Under EIP-8151 a validator whose account has real code recovers to nothing, so a batch including it reverts; the other validators can still form a batch of 7 while 7 of them have no real code, and the migrated validator still attests by its own call. The owner (Safe 0x98d8...7c7a, 4 of 7) adds validators (757) and removes them through removal mode (778, 795-823). All 10 validators have no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's root issue (rotate-signer-before-migrating): a validator with real code is not refused, since it can do the same attestation by a direct call (simulated from two validators at the block), so this is a signed-shortcut notice; the owner's replacement path is in the action.
- Ruled out: an ERC-1271 route for a validator with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code; the batch path uses ECDSA only.
- Ruled out: a failure with nobody migrating: the recovery is Solidity's ecrecover with all gas, no fixed amount; the dossier lists no replay for this code, so no gas-limit card is proposed.
- Ruled out: validators already affected: all 10 stored validators have empty code at the block.
- Ruled out: dormancy: 35,882 bridging requests have been made and removal mode is off, so both attestation paths are open at the block.
- Ruled out: unused implementation: this proxy is the bridge in use; the spare deployment 0xa0e0...c599 of the same code has no owner and no validators and is its own row.
- Ruled out: tBTC's own permit (bridgeTBTCWithPermit) is the token's recovery, not this contract's, and is not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
