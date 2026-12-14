---
id: qutiepacks-3e67b34f-rotate-signer-before-migrating
format: 2
title: QUTIE pack sale signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer account takes real code; the owner can point the contract at a new key
  with updateSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e67b34f4d76c15fc083501cba838c176ba899f6'
  name: QUTIEPacks
  code: verified
  code_url: https://etherscan.io/address/0x3e67b34f4d76c15fc083501cba838c176ba899f6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x69f0554e003526d90b3927f52625f70f599d4a20'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with updateSigner before moving account 0x69f0...4a20 to real code.
evidence_level: source
checks:
- id: ecdsa-mint
  source: '0x3e67b34f4d76c15fc083501cba838c176ba899f6'
  file: contracts/QUTIEPacks.sol
  lines:
  - 315
  - 316
  has: require(recoveredSigner == signerAddress, "Invalid signature");
  says: mintPack recovers the signer with ECDSA and requires it to be the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-reveal
  source: '0x3e67b34f4d76c15fc083501cba838c176ba899f6'
  file: contracts/QUTIEPacks.sol
  lines:
  - 423
  - 424
  has: address recoveredSigner = ethSignedHash.recover(signature);
  says: revealPackOpening recovers the signer with ECDSA and requires it to be the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x3e67b34f4d76c15fc083501cba838c176ba899f6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a zero recovery is an invalid signature, which recover turns into a revert
  for:
  - what
- id: rotate
  source: '0x3e67b34f4d76c15fc083501cba838c176ba899f6'
  file: contracts/QUTIEPacks.sol
  lines:
  - 635
  - 640
  has: signerAddress = _newSigner;
  says: updateSigner, owner only, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: phaseguard
  source: '0x3e67b34f4d76c15fc083501cba838c176ba899f6'
  file: contracts/QUTIEPacks.sol
  line: 285
  has: require(currentPhase == MintPhase.WHITELIST || currentPhase == MintPhase.PUBLIC, "Minting not open");
  says: mintPack runs only in the whitelist or public phase
  for:
  - what
- id: setphase
  source: '0x3e67b34f4d76c15fc083501cba838c176ba899f6'
  file: contracts/QUTIEPacks.sol
  line: 596
  has: function setMintPhase(MintPhase _newPhase) external onlyOwner {
  says: the owner sets the mint phase
  for:
  - notes
- id: signer
  call: '0x3e67b34f4d76c15fc083501cba838c176ba899f6'
  fn: signerAddress()(address)
  is: '0x69f0554e003526d90b3927f52625f70f599d4a20'
  says: the stored signer
  for:
  - action
  - evidence-2
- id: owner
  call: '0x3e67b34f4d76c15fc083501cba838c176ba899f6'
  fn: owner()(address)
  is: '0x69f0554e003526d90b3927f52625f70f599d4a20'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownereoa
  code: '0x69f0554e003526d90b3927f52625f70f599d4a20'
  is: empty
  says: the owner and signer account has no code
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x69f0554e003526d90b3927f52625f70f599d4a20'
  is: 33
  says: the owner and signer account has sent 33 transactions
  for:
  - notes
- id: phase
  call: '0x3e67b34f4d76c15fc083501cba838c176ba899f6'
  fn: currentPhase()(uint8)
  is: '0'
  says: the mint phase is CLOSED
  for:
  - evidence-3
  - what
- id: minted
  call: '0x3e67b34f4d76c15fc083501cba838c176ba899f6'
  fn: totalPacksMinted()(uint256)
  is: '0'
  says: no pack has been minted
  for:
  - evidence-3
  - what
- id: chums
  call: '0x3e67b34f4d76c15fc083501cba838c176ba899f6'
  fn: chumsContract()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the Chums contract is not set
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3e67b34f4d76c15fc083501cba838c176ba899f6'
  is: '0'
  says: the contract holds no ETH
  for:
  - evidence-3
- id: pams
  source: '0x3e67b34f4d76c15fc083501cba838c176ba899f6'
  file: contracts/QUTIEPacks.sol
  lines:
  - 193
  - 194
  has: require(currentPhase == MintPhase.PAMS_HOLDER, "Not PaMs holder phase");
  says: PaMs holders claim free packs without a signature, only in the PaMs holder phase
  for:
  - notes
- id: withdraw
  source: '0x3e67b34f4d76c15fc083501cba838c176ba899f6'
  file: contracts/QUTIEPacks.sol
  lines:
  - 682
  - 690
  has: function withdraw() external onlyOwner {
  says: the owner withdraws the contract's ETH
  for:
  - notes
- id: allgas
  source: '0x3e67b34f4d76c15fc083501cba838c176ba899f6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses Solidity's ecrecover with no fixed gas
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3e67b34f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: QUTIEPacks 0x3e67b34f: mintPack and revealPackOpening recover a backend signature with OZ ECDSA.recover
    and require it to equal signerAddress. OZ ECDSA reverts on a zero recovery, so under EIP-8151 the paid pack
    sale and pack opening stop if the signer''s account takes real code; an EIP-7702 delegation keeps working. The
    owner can replace the signer with updateSigner (onlyOwner, a direct call). At block 26438999 the owner and the
    signer are the same account, 0x69f0...4a20, which has no code and nonce 33. currentPhase is 0 (CLOSED), totalPacksMinted
    is 0, chumsContract is unset and the contract holds no ETH. It is dormant, not closed: the owner can open minting
    with setMintPhase. Rated INFORMATIONAL, impact liveness, PQ-17 rotate-signer-before-migrating. Free PaMs-holder
    claims need no signature, but that is a different act. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm both paths require the replaceable ECDSA signer; the sale is dormant and restartable, with no equivalent bypass or duplicate finding."
  claims: "d8c9fc7f1f015be73da078507bd26d2c94a70c8e2914b90b82bdc8119a5d6008"
related: []
---

## What happens

Pack sales and pack opening need an ECDSA signature from a stored signer that the owner can replace. If that signer's account takes real code, both stop; an EIP-7702 delegation keeps working. At the block minting is closed and no pack has been minted.

## Evidence

- [mintPack and revealPackOpening](https://etherscan.io/address/0x3e67b34f4d76c15fc083501cba838c176ba899f6#code) recover the signature with ECDSA and require it to match the stored signer.
- The [owner](https://etherscan.io/address/0x69f0554e003526d90b3927f52625f70f599d4a20), an account without code, is also the signer and replaces the signer with updateSigner.
- At the block the [mint phase](https://etherscan.io/address/0x3e67b34f4d76c15fc083501cba838c176ba899f6#readContract) is closed, no pack has been minted and the contract holds no ETH.

## Reviewer notes

### Mechanism

mintPack (lines 277-351) requires the WHITELIST or PUBLIC phase, hashes chain id, this address, the caller, nonce, expiry, pack number, free-pack flag and phase, recovers the signer with OpenZeppelin ECDSA.recover and requires it to equal signerAddress. revealPackOpening (lines 380-448) does the same for the three Chum ids of a committed pack, then mints them through chumsContract and burns the pack. ECDSA.recover reverts ECDSAInvalidSignature when ecrecover returns zero (ECDSA lines 148-150, 173), so under EIP-8151 a signer whose account has real code makes both calls revert. updateSigner (lines 635-640, onlyOwner) replaces signerAddress with any non-zero address; it is a direct call, so the owner can still call it after its own account takes code. At block 26,438,999 the owner and the signer are the same account 0x69f0...4a20, which has no code and nonce 33. currentPhase is 0 (CLOSED), totalPacksMinted is 0, chumsContract is unset and the contract holds no ETH; the owner can open minting with setMintPhase (line 596), so the sale is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: both functions call ECDSA.recover only (lines 315-316, 423-424).
- Ruled out: the same act by a direct call: claimPamsHolderPack mints free packs to PaMs holders without a signature (line 193), but only in the PaMs holder phase and without payment, which is a different act; the owner functions set the phase, price and signer and withdraw ETH (lines 596-690).
- Ruled out: a closed path: the owner 0x69f0...4a20 is an account without code that can open minting with setMintPhase.
- Ruled out: a gas budget fixed in code: ECDSA.recover uses Solidity's ecrecover, which forwards the gas it needs (ECDSA line 148).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
