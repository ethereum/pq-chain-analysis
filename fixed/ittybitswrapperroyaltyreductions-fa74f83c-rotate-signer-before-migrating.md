---
id: ittybitswrapperroyaltyreductions-fa74f83c-rotate-signer-before-migrating
format: 2
title: Wrapping stops for depositors if the attestor's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the attestor's account takes real code, and the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa74f83cbff3ff4eab2d9104d31a459e61cc0f12'
  name: IttybitsWrapperRoyaltyReductions
  code: verified
  code_url: https://etherscan.io/address/0x8414772c41c27f2750cdb84bee93c3a9afee8427#code
  proxy_of: '0x8414772c41c27f2750cdb84bee93c3a9afee8427'
  copies: 1
  upgradeable: 'yes'
  admin: '0x20c9293844366dc29ffdce69ead0f85a48fdde8b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Pause attested minting and replace the attestor key with setAttestorConfiguration before that account takes
  real code.
evidence_level: source
checks:
- id: deposit
  source: '0x8414772c41c27f2750cdb84bee93c3a9afee8427'
  file: src/production/IttybitsWrapper.sol
  line: 457
  has: state.pendingDepositBlocks[msg.sender][ethscriptionId] = block.number;
  says: a deposit is recorded from the caller's own address, with no signature
  for:
  - what
- id: recover
  source: '0x8414772c41c27f2750cdb84bee93c3a9afee8427'
  file: src/production/IttybitsWrapper.sol
  line: 535
  has: address recovered = ECDSA.recover(digest, signature);
  says: the deposit attestation is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: precompile
  source: '0x8414772c41c27f2750cdb84bee93c3a9afee8427'
  file: ../node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 195
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer comes from the precompile, and its code is never read
  for:
  - evidence-1
  - what
- id: match
  source: '0x8414772c41c27f2750cdb84bee93c3a9afee8427'
  file: src/production/IttybitsWrapper.sol
  lines:
  - 536
  - 538
  has: if (recovered != state.attestorSigner) { revert InvalidAttestationSigner(recovered, state.attestorSigner);
    }
  says: the recovered address must equal the signer kept in storage
  for:
  - evidence-1
  - what
- id: signer
  call: '0xfa74f83cbff3ff4eab2d9104d31a459e61cc0f12'
  fn: attestorSigner()(address)
  is: '0xea9ec632146e161106ec68f6efeb316acc09d618'
  says: the signer the contract keeps at the block
  for:
  - what
- id: signer-nocode
  code: '0xea9ec632146e161106ec68f6efeb316acc09d618'
  is: empty
  says: the attestor account holds no code today
  for:
  - notes
- id: setter
  source: '0x8414772c41c27f2750cdb84bee93c3a9afee8427'
  file: src/production/IttybitsWrapper.sol
  lines:
  - 381
  - 384
  has: function setAttestorConfiguration(address newSigner, bytes32 newPolicyHash, bytes32 newSourceDigest) external
    onlyOwner
  says: the owner can install a new attestor key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setterpause
  source: '0x8414772c41c27f2750cdb84bee93c3a9afee8427'
  file: src/production/IttybitsWrapper.sol
  line: 386
  has: if (!state.attestedMintingPaused) revert AttestedMintingMustBePaused();
  says: the key can be replaced only while attested minting is paused
  for:
  - action
  - evidence-2
- id: writes
  source: '0x8414772c41c27f2750cdb84bee93c3a9afee8427'
  file: src/production/IttybitsWrapper.sol
  line: 635
  has: state.attestorSigner = newSigner;
  says: the setter writes the stored attestor key
  for:
  - evidence-2
- id: owner
  call: '0xfa74f83cbff3ff4eab2d9104d31a459e61cc0f12'
  fn: owner()(address)
  is: '0x20c9293844366dc29ffdce69ead0f85a48fdde8b'
  says: the owner that can replace the key, at the block
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0x20c9293844366dc29ffdce69ead0f85a48fdde8b'
  is: 141
  says: the owner account has sent 141 transactions, so it is live
  for:
  - notes
- id: setter-owner
  call: '0xfa74f83cbff3ff4eab2d9104d31a459e61cc0f12'
  fn: setAttestorConfiguration(address,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  from: '0x20c9293844366dc29ffdce69ead0f85a48fdde8b'
  reverts_with: '0x5e7686d3'
  says: the owner's call passes the owner check and stops only at the paused requirement
  for:
  - action
  - evidence-2
- id: setter-other
  call: '0xfa74f83cbff3ff4eab2d9104d31a459e61cc0f12'
  fn: setAttestorConfiguration(address,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: any other caller is refused as not the owner
  for:
  - evidence-2
- id: minting
  call: '0xfa74f83cbff3ff4eab2d9104d31a459e61cc0f12'
  fn: attestedMintingPaused()(bool)
  is: false
  says: attested minting is open at the block
  for:
  - justification
  - what
- id: supply
  call: '0xfa74f83cbff3ff4eab2d9104d31a459e61cc0f12'
  fn: wrappedSupply()(uint256)
  is: 989
  says: 989 tokens are wrapped at the block
  for:
  - evidence-3
  - what
- id: custody
  source: '0x8414772c41c27f2750cdb84bee93c3a9afee8427'
  file: src/production/IttybitsWrapper.sol
  line: 544
  has: state.custodyPreviousOwners[tokenId] = attestation.depositor;
  says: the wrapper records the depositor as the previous owner of the ethscription it holds
  for:
  - evidence-3
- id: unwrap
  source: '0x8414772c41c27f2750cdb84bee93c3a9afee8427'
  file: src/production/IttybitsWrapper.sol
  lines:
  - 570
  - 572
  has: emit ethscriptions_protocol_TransferEthscriptionForPreviousOwner(previousOwner, recipient, ethscriptionId);
  says: unwrapping sends the ethscription out to the recipient the token owner picks
  for:
  - evidence-3
- id: return-call
  source: '0x8414772c41c27f2750cdb84bee93c3a9afee8427'
  file: src/production/IttybitsWrapper.sol
  lines:
  - 238
  - 239
  has: function returnPendingEthscriptions(bytes32[] calldata ethscriptionIds) external {
  says: returning a pending deposit takes only ethscription ids, no signature
  for:
  - notes
- id: return-emit
  source: '0x8414772c41c27f2750cdb84bee93c3a9afee8427'
  file: src/production/IttybitsWrapper.sol
  line: 262
  has: emit ethscriptions_protocol_TransferEthscriptionForPreviousOwner(msg.sender, msg.sender, ethscriptionId);
  says: the wrapper hands a pending ethscription back to the caller
  for:
  - notes
- id: no1271
  bytecode: '0x8414772c41c27f2750cdb84bee93c3a9afee8427'
  has: 1626ba7e
  absent: true
  says: the runtime code has no final ERC-1271 selector
  for:
  - evidence-1
- id: no1271-legacy
  bytecode: '0x8414772c41c27f2750cdb84bee93c3a9afee8427'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - evidence-1
- id: allgas
  bytecode: '0x8414772c41c27f2750cdb84bee93c3a9afee8427'
  has: 60015afa
  says: the precompile call pushes 0x01 and forwards all gas
  for:
  - notes
- id: no-renounce
  source: '0x8414772c41c27f2750cdb84bee93c3a9afee8427'
  file: src/production/IttybitsWrapper.sol
  lines:
  - 429
  - 431
  has: function renounceOwnership() public pure override { revert OwnershipRenunciationDisabled(); }
  says: the owner cannot renounce ownership
  for:
  - notes
- id: upgrades
  call: '0xfa74f83cbff3ff4eab2d9104d31a459e61cc0f12'
  fn: upgradesFrozen()(bool)
  is: false
  says: upgrades are not frozen, so the owner could also deploy new code
  for:
  - notes
- id: impl-uninit
  call: '0x8414772c41c27f2750cdb84bee93c3a9afee8427'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation was never initialized and is not in use alone
  for:
  - notes
- id: pause-owner
  call: '0xfa74f83cbff3ff4eab2d9104d31a459e61cc0f12'
  data: '0x3eb4cd2c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x20c9293844366dc29ffdce69ead0f85a48fdde8b'
  is: 0x
  says: the owner can pause attested minting at the block, the step the replacement requires first
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fa74f83c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-62, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The ERC-1967 proxy 0xfa74f83c (76 bytes, admin/owner 0x20c92938) runs IttybitsWrapperRoyaltyReductions
    at 0x8414772c; the implementation itself was never initialized (owner, attestorSigner and wrappedSupply read
    0 there) and was removed, so this card is the proxy''s own state. _mintWithAttestation (IttybitsWrapper.sol
    468-559) hashes the deposit attestation, recovers with ECDSA.recover (535) and reverts unless the result equals
    the stored attestorSigner (536-538); no ERC-1271 selector is in the runtime code, and the precompile call forwards
    all gas, so neither ERC-1271 nor a fixed gas amount applies. At the block attestedMintingPaused and depositsPaused
    are false, attestorSigner is 0xea9Ec632 (an EOA with nonce 0) and wrappedSupply is 989, so the path is open.
    The owner 0x20c92938 (EOA, nonce 141) can pause attested minting (simulated ok) and then call setAttestorConfiguration,
    which reverts only with AttestedMintingMustBePaused; renounceOwnership reverts and upgradesFrozen is false.
    PQ-17, INFORMATIONAL, liveness: only the attestor''s own migration breaks it, and the owner rotates the key
    first. Nothing is locked: a recorded deposit is returned by its depositor with no signature (returnPendingEthscriptions).
    Correction: the refuter''s pause simulation was added as the check pause-owner, which backs the action''s first
    step. No scan, use or replay data exists for this added row; the evidence is the source and the block state.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proxy's only mint path recovers with ECDSA and compares to the stored attestor (535-538), no ERC-1271 selector is in the code, the path is open (attestedMintingPaused false, 989 wrapped), and the live owner can pause and replace the key."
  claims: "2ecbc7514429c010dd7296d32d263dae7b00a08b1de8ab23315c1eb2355fcb15"
related: []
---

## What happens

This contract wraps a deposited ethscription into a token on its stored attestor key's signature. If that account takes real code its signatures are refused and wrapping stops until the owner replaces the key. Minting is open and 989 tokens are wrapped; an EIP-7702 delegation still works.

## Evidence

- [mintWithAttestation](https://etherscan.io/address/0x8414772c41c27f2750cdb84bee93c3a9afee8427#code) recovers the deposit signature with ECDSA and reverts unless it equals the stored attestor signer.
- [setAttestorConfiguration](https://etherscan.io/address/0x8414772c41c27f2750cdb84bee93c3a9afee8427#code) is owner-only, needs attested minting paused, and writes the stored signer.
- [The proxy](https://etherscan.io/address/0xfa74f83cbff3ff4eab2d9104d31a459e61cc0f12#readProxyContract) reports 989 wrapped tokens, one ethscription in custody for each.

## Reviewer notes

### Mechanism

_mintWithAttestation (IttybitsWrapper.sol, lines 468-559) is reached from mintWithAttestation and mintBatchWithAttestations. It hashes the EIP-712 deposit attestation (line 533), recovers the signer with ECDSA.recover (line 535) and reverts unless the result equals the stored attestorSigner (lines 536-538). No ERC-1271 call is made: neither isValidSignature selector is in the runtime code. setAttestorConfiguration (lines 381-388, onlyOwner) writes the signer, policy hash and source digest through _setAttestorConfiguration (lines 626-641), and reverts unless attested minting is paused (line 386). ECDSA.recover calls the ecrecover precompile itself (ECDSA.sol, lines 190-195), and the runtime code forwards all gas, so no fixed gas amount is involved. Under EIP-8151 the precompile returns nothing for an account with real code, so the recovery reverts and every mint fails until the key is replaced.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the attestor: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code; the only recovery is ECDSA.recover at line 535.
- Ruled out: a fixed gas amount: the precompile call pushes 0x01 and forwards all gas (60015afa), so no constant 3,000 is given.
- Ruled out: a closed path: attestedMintingPaused is false and attestorSigner is set at the block, so the signed path is open.
- Ruled out: nobody able to rotate: owner() is 0x20c9293844366DC29fFDCE69Ead0f85a48Fdde8b, an account with 141 transactions sent; its call to the setter stops only at the pause requirement, another caller is refused, and renounceOwnership reverts.
- Ruled out: the implementation address: never initialized (owner, attestorSigner and wrappedSupply read 0 there), so the card is the proxy's own state.
- Ruled out: a loss to depositors: a recorded deposit is returned by its depositor with no signature (returnPendingEthscriptions), so nothing is locked.
- Ruled out: a re-check of a signature another party holds: the mint checks it in the same call that uses it, and the depositor can take a pending deposit back without the attestor, so this is the rotation notice.
- Ruled out: a replay or scanner count: the row has no scan, use, replays or signers, so nothing rests on them; the evidence is the source and the state at the block.
- Ruled out: an upgrade beside the rotation: upgradesFrozen is false, so the owner could also deploy new code.
- Ruled out: other copies: the row records one address running this code, so no copy carries this state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
