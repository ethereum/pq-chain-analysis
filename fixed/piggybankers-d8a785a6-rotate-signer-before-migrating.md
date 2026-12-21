---
id: piggybankers-d8a785a6-rotate-signer-before-migrating
format: 2
title: PiggyBankers presale mints stop if the presale signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the presale signer's account takes real code; the owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd8a785a6818dd38be350dcac7b8a1c4ae65f09a3'
  name: PiggyBankers
  code: verified
  code_url: https://etherscan.io/address/0xd8a785a6818dd38be350dcac7b8a1c4ae65f09a3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf5589774a3c8022c65f5fce5e1bc8ce642b4954d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Have the owner set a fresh presale signer address with setPresaleAddress before that signer's account takes
  real code.
evidence_level: source
checks:
- id: voucher-recover
  source: '0xd8a785a6818dd38be350dcac7b8a1c4ae65f09a3'
  file: contracts/PiggyBankers.sol
  lines:
  - 57
  - 60
  has: referenceAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: the mint recovers the voucher's signer with ECDSA and compares it with a reference address
  for:
  - evidence-1
  - what
- id: voucher-compare
  source: '0xd8a785a6818dd38be350dcac7b8a1c4ae65f09a3'
  file: contracts/PiggyBankers.sol
  lines:
  - 82
  - 89
  has: verifyAddressSigner( presaleAddress, hashMessage(max, msg.sender), signature )
  says: the reference is the stored presaleAddress; a mismatch fails the mint
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-precompile
  source: '0xd8a785a6818dd38be350dcac7b8a1c4ae65f09a3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile, which EIP-8151 changes
  for:
  - what
- id: signer-stored
  source: '0xd8a785a6818dd38be350dcac7b8a1c4ae65f09a3'
  file: contracts/PiggyBankers.sol
  line: 19
  has: address private presaleAddress = 0xC1aA8a41daBb016C4D369116f5Ae111fC3576D55;
  says: the constructor set the presale signer address
  for:
  - what
- id: signer-slot
  storage: '0xd8a785a6818dd38be350dcac7b8a1c4ae65f09a3'
  slot: 19
  is: '0x000000000000000000000000c1aa8a41dabb016c4d369116f5ae111fc3576d55'
  says: the stored presale signer is unchanged at the block
  for:
  - what
- id: signer-no-code
  code: '0xc1aa8a41dabb016c4d369116f5ae111fc3576d55'
  is: empty
  says: the presale signer's account has no code at the block
  for:
  - justification
- id: owner-call
  call: '0xd8a785a6818dd38be350dcac7b8a1c4ae65f09a3'
  fn: owner()(address)
  is: '0xf5589774a3c8022c65f5fce5e1bc8ce642b4954d'
  says: the owner that can call the setters
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xf5589774a3c8022c65f5fce5e1bc8ce642b4954d'
  is: empty
  says: the owner is an externally owned account
  for:
  - notes
- id: owner-live
  nonce: '0xf5589774a3c8022c65f5fce5e1bc8ce642b4954d'
  min: 1
  says: the owner has sent transactions, so the key is live
  for:
  - action
  - what
- id: setter
  source: '0xd8a785a6818dd38be350dcac7b8a1c4ae65f09a3'
  file: contracts/PiggyBankers.sol
  lines:
  - 171
  - 174
  has: presaleAddress = _newAddress;
  says: setPresaleAddress, an owner function, writes the stored signer address
  for:
  - action
  - justification
  - what
- id: paused-call
  call: '0xd8a785a6818dd38be350dcac7b8a1c4ae65f09a3'
  fn: paused()(bool)
  is: true
  says: the sale is paused at the block
  for:
  - what
- id: presale-start-call
  call: '0xd8a785a6818dd38be350dcac7b8a1c4ae65f09a3'
  fn: presaleStart()(uint256)
  is: 0
  says: the presale start is unset at the block
  for:
  - what
- id: presale-window
  source: '0xd8a785a6818dd38be350dcac7b8a1c4ae65f09a3'
  file: contracts/PiggyBankers.sol
  lines:
  - 90
  - 93
  has: presaleStart > 0 && block.timestamp >= presaleStart
  says: a presale mint also requires presaleStart set above zero
  for:
  - what
- id: unpause-setter
  source: '0xd8a785a6818dd38be350dcac7b8a1c4ae65f09a3'
  file: contracts/PiggyBankers.sol
  lines:
  - 147
  - 149
  has: function unpauseSale() external onlyOwner
  says: the owner can lift the pause
  for:
  - what
- id: presalestart-setter
  source: '0xd8a785a6818dd38be350dcac7b8a1c4ae65f09a3'
  file: contracts/PiggyBankers.sol
  lines:
  - 135
  - 137
  has: function setPresaleStart(uint256 _start) external onlyOwner
  says: the owner can set the presale start again
  for:
  - what
- id: supply-call
  call: '0xd8a785a6818dd38be350dcac7b8a1c4ae65f09a3'
  fn: totalSupply()(uint256)
  is: 1851
  says: 1,851 tokens are minted at the block
  for:
  - what
- id: cap-call
  call: '0xd8a785a6818dd38be350dcac7b8a1c4ae65f09a3'
  fn: maxSupply()(uint256)
  is: 7777
  says: the cap is 7,777, so it is not reached
  for:
  - what
- id: presale-tx
  tx: '0xb7c302018e03d0c98cae9992675e1d0f654e717a14264f6a011208edc3bdceb8'
  to: '0xd8a785a6818dd38be350dcac7b8a1c4ae65f09a3'
  ok: true
  says: a presale mint succeeded through the signed path
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d8a785a6, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PiggyBankers NFT (verified source): the presale mint recovers each voucher with plain ECDSA (OZ
    ECDSA.sol line 173) and compares it with the stored presaleAddress in slot 19 (0xc1aa8a41, the constructor value
    — correcting the old note''s claim that the signer is the owner; the owner 0xf5589774 can only replace it via
    setPresaleAddress), with no ERC-1271 selector in the runtime code. Re-rated LOW to INFORMATIONAL: PQ-17 migration
    notice, dormant but reopenable — paused at the block, presale start unset, 1,851 of 7,777 minted, and the live
    owner EOA (44 transactions) can unpauseSale and setPresaleStart; once reopened, voucher mints revert when the
    signer''s account takes real code; an EIP-7702 delegation keeps working. The stored signer is an EOA that has
    never sent a transaction; the recent contract use is NFT transfers, not mints (stated). 0 ETH held. Author and
    refuter agree (24 re-run checks, including the split-ABI encoding resolution of the two revert strings); no
    correction to the draft.'
- who: "reader-88"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint alone recovers via ecrecover against stored presaleAddress (slot 19 at block, owner-only setter, no ERC-1271 twin); path dormant but reopenable by live EOA owner; no duplicate card."
  claims: "a325803c63b18a145f0f0b2d8aaa442d2746006a37ab7c195337317a09499933"
related: []
---

## What happens

Presale mints need a voucher signature from a stored signer address, recovered with ECDSA. At the block the sale is paused, the presale start unset and the cap not reached; the owner can reopen it. If that signer's account takes real code, presale mints fail until the owner replaces that address.

## Evidence

- The [verified source](https://etherscan.io/address/0xd8a785a6818dd38be350dcac7b8a1c4ae65f09a3#code) recovers each presale voucher with ECDSA and requires the signer to match a stored address.
- A [presale mint](https://etherscan.io/tx/0xb7c302018e03d0c98cae9992675e1d0f654e717a14264f6a011208edc3bdceb8) succeeded with a voucher signed by the stored signer address.

## Reviewer notes

### Mechanism

presaleMint (lines 74-99) requires verifyAddressSigner(presaleAddress, hashMessage(max, msg.sender), signature): hashMessage is keccak256(abi.encode(max, buyer)), wrapped with toEthSignedMessageHash and recovered by OpenZeppelin ECDSA, whose tryRecover calls the ecrecover precompile (ECDSA.sol line 173) and treats an empty result as an invalid signature. The recovered address must equal the private storage variable presaleAddress (line 19, set in the constructor to 0xC1aA8a41daBb016C4D369116f5Ae111fC3576D55); storage slot 19 still holds that value at the block, and no other line of the verified source recovers a signature, with no ERC-1271 path. Under EIP-8151 an account that holds real code recovers as empty, so while the stored signer's account holds code every presale mint reverts in the recovery. State at the block: paused() is true, presaleStart() is 0 (a mint also needs presaleStart above zero), 1,851 of the 7,777 cap minted, and the presale signer is an EOA that has never sent a transaction. The owner 0xF558…954d is an EOA with 44 outgoing transactions; unpauseSale, setPresaleStart, setMaxSupply and setPresaleAddress are all onlyOwner, so the dormant path can be reopened, and setPresaleAddress is the only way to move the trust to another key: the signer itself cannot rotate it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 or code-size branch in the verified source: the voucher is only tried with ecrecover, so a signer with real code has no other way to count.
- Ruled out: The voucher is checked in the mint call itself; nobody holds it for a later on-chain check, so this is not a rechecked-signature case.
- Ruled out: The public sale mint needs no signature, but the presale gate has no direct form: only the stored signer vouches for a presale buyer.
- Ruled out: The path is not closed for good: paused and presaleStart are owner-set switches, the owner is an EOA that has sent 44 transactions, and 5,926 tokens remain under the 7,777 cap.
- Ruled out: No fixed gas on the recovery: it runs inside the mint call with the call's own gas; the study's scan records no constant gas for it and no replay for this family.
- Ruled out: The filed row's rule ('the signer is the owner') does not match the code: the compared address is the constructor's presale signer, not the owner; the owner can only replace it.
- Ruled out: The latest transactions traced are token transfers and other calls, none a mint and none recovering a signature (the dossier's trace read).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
