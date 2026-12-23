---
id: howlerzchamps-4f32deff-fixed-signer
format: 2
title: Howlerz champion swaps stop if the fixed signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the key is fixed, so only a new deployment
  replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f32deff86daed546e5a9a10c98e068f9bb5ea60'
  name: HowlerzChamps
  code: verified
  code_url: https://etherscan.io/address/0x4f32deff86daed546e5a9a10c98e068f9bb5ea60#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf57e485905f5f7de581a1dcae0411f9b86da8f51'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer key's account off real code, or deploy a new contract with a replaceable signer before that
  key migrates.
evidence_level: source
checks:
- id: const
  source: '0x4f32deff86daed546e5a9a10c98e068f9bb5ea60'
  file: contracts/HowlerzChamps.sol
  line: 28
  has: address public constant signerAddress = 0x7d1c1c1Fb80897fa9e08703faedBF8A6A25582f8;
  says: the signer key is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mintsig
  source: '0x4f32deff86daed546e5a9a10c98e068f9bb5ea60'
  file: contracts/HowlerzChamps.sol
  lines:
  - 58
  - 59
  has: require(recoveredAddress == signerAddress, 'Bad signature');
  says: mint recovers the signer with ECDSA and requires the constant key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: feedsig
  source: '0x4f32deff86daed546e5a9a10c98e068f9bb5ea60'
  file: contracts/HowlerzChamps.sol
  lines:
  - 78
  - 79
  has: require(recoveredAddress == signerAddress, 'Bad signature');
  says: feedHowler recovers the signer with ECDSA and requires the constant key
  for:
  - evidence-1
  - what
- id: hashsender
  source: '0x4f32deff86daed546e5a9a10c98e068f9bb5ea60'
  file: contracts/HowlerzChamps.sol
  lines:
  - 47
  - 49
  has: msg.sender,
  says: the signed message names the caller, so the holder sends the swap, not the signer
  for:
  - what
- id: swapin
  source: '0x4f32deff86daed546e5a9a10c98e068f9bb5ea60'
  file: contracts/HowlerzChamps.sol
  lines:
  - 61
  - 62
  has: IHowlerz(howlerzAddress).transferFrom(msg.sender, address(this), howlerid);
  says: mint pulls the caller's Howlerz and Prey NFTs into the contract
  for:
  - what
  - whose
- id: champto
  source: '0x4f32deff86daed546e5a9a10c98e068f9bb5ea60'
  file: contracts/HowlerzChamps.sol
  line: 63
  has: _mint(msg.sender, championid);
  says: the champion is minted to the caller
  for:
  - what
  - whose
- id: signer
  call: '0x4f32deff86daed546e5a9a10c98e068f9bb5ea60'
  fn: signerAddress()(address)
  is: '0x7d1c1c1fb80897fa9e08703faedbf8a6a25582f8'
  says: the contract checks this key at the block
  for:
  - evidence-2
- id: signercode
  code: '0x7d1c1c1fb80897fa9e08703faedbf8a6a25582f8'
  is: empty
  says: the signer key's account has no code at the block, so the swap works today
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signernonce
  nonce: '0x7d1c1c1fb80897fa9e08703faedbf8a6a25582f8'
  min: 59
  says: the signer key has sent transactions and is presumed live
  for:
  - evidence-2
- id: howlerzbal
  call: '0x40cf6a63c35b6886421988871f6b74cc86309940'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4f32deff86daed546e5a9a10c98e068f9bb5ea60'
  is: '1137'
  says: the contract holds 1,137 Howlerz NFTs swapped in by holders
  for:
  - whose
- id: preybal
  call: '0x057847a1c11a34d1a92fb61e87d38707a9ee34c7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4f32deff86daed546e5a9a10c98e068f9bb5ea60'
  is: '1129'
  says: the contract holds 1,129 Prey NFTs swapped in by holders
  for:
  - whose
- id: signer-nonce-21m
  nonce: '0x7d1c1c1fb80897fa9e08703faedbf8a6a25582f8'
  is: 58
  at: 21000000
  says: the signer key sent a transaction after block 21,000,000 (59 at the pinned block)
  for:
  - action
- id: howlerz-1137-2023
  call: '0x40cf6a63c35b6886421988871f6b74cc86309940'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4f32deff86daed546e5a9a10c98e068f9bb5ea60'
  is: '1137'
  at: 18500000
  says: the contract already held 1,137 Howlerz in November 2023, the same as at the pinned block
  for:
  - notes
- id: howlerz-1134-sep2023
  call: '0x40cf6a63c35b6886421988871f6b74cc86309940'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4f32deff86daed546e5a9a10c98e068f9bb5ea60'
  is: '1134'
  at: 18250000
  says: the last swaps were between late September and early November 2023
  for:
  - notes
- id: prey-1129-2024
  call: '0x057847a1c11a34d1a92fb61e87d38707a9ee34c7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4f32deff86daed546e5a9a10c98e068f9bb5ea60'
  is: '1129'
  at: 19000000
  says: the Prey held is unchanged since January 2024
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4f32deff, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: activity: the swaps have been dormant since about October 2023 (Howlerz 1,137 and Prey 1,129
    held unchanged since then), while the signer key stays live; the card should state the dormancy instead of ''not
    established''; action: empty, but a notice must say what to do first; it should say to keep the constant signer
    key''s account off real code, or deploy a new contract with a replaceable signer before migrating it (the card
    was edited after this answer)'
- who: reader-193, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HowlerzChamps: mint and feedHowler accept only signatures from a signer address that is a constant
    in the code; holders send the swaps and cannot make it vouch. PQ-17 INFORMATIONAL with unfixed: third-party
    under the owner''s PQ-17 ruling of 2026-12-19. Corrections by the reader on the refuter''s objections: the swaps
    have been idle since late 2023 (Howlerz held 1,134 at block 18,250,000 and 1,137 at 18,500,000 as now; Prey
    unchanged since 19,000,000) while the signer key stays live (nonce 58 at 21,000,000, 59 now): added to the notes
    with the refuter''s checks, which answered the author''s open question; the action is now written (keep the
    key off real code, or redeploy with a replaceable signer), so the card is confirmed.'
- who: "reader-193"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. HowlerzChamps: mint and feedHowler accept only signatures from a signer address that is a constant in the code; holders send the swaps and cannot make it vouch. PQ-17 INFORMATIONAL with unfixed: third-party under the owner's PQ-17 ruling of 2026-12-19. Corrections by the reader on the refuter's objections: the swaps have been idle since late 2023 (Howlerz held 1,134 at block 18,250,000 and 1,137 at 18,500,000 as now; Prey unchanged since 19,000,000) while the signer key stays live (nonce 58 at 21,000,000, 59 now): added to the notes with the refuter's checks, which answered the author's open question; the action is now written (keep the key off real code, or redeploy with a replaceable signer), so the card is confirmed."
  claims: "0272069a4f25e90bd8be42ccad6b58286847fbcad73b7e1381a5bcae206e31f3"
related: []
---

## What happens

A holder swaps a Howlerz and a Prey NFT, or two Howlerz, for a champion NFT when a signature from one key written into the code approves it. If that key's account takes real code, the swaps fail; the holders who send them cannot make the key vouch. An EIP-7702 delegation keeps working.

## Evidence

- [mint and feedHowler](https://etherscan.io/address/0x4f32deff86daed546e5a9a10c98e068f9bb5ea60#code) require the recovered address to equal the constant signerAddress.
- The [signer key](https://etherscan.io/address/0x7d1c1c1Fb80897fa9e08703faedBF8A6A25582f8) has no code and has sent 59 transactions.

## Reviewer notes

### Mechanism

mint (HowlerzChamps.sol, lines 46-64) and feedHowler (lines 66-84) hash msg.sender with the token ids, recover the signer with OpenZeppelin ECDSA.recover and require it to equal signerAddress, a constant (line 28). On a match they pull the caller's Howlerz (and Prey) NFTs into the contract and mint the champion to the caller. No function changes signerAddress and the contract is not a proxy, so only a new deployment changes the key. The caller is the holder, not the signer, so under the amended EIP-8151 the holder cannot make the signer's account vouch: a third party loses.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for a signer with code: mint and feedHowler only call ECDSA.recover (lines 58-59, 78-79).
- Ruled out: a setter for the key: signerAddress is a constant (line 28); setContractAddress (lines 230-236) only changes the Howlerz and Prey addresses.
- Ruled out: a direct path: ownerMint (lines 209-211) lets the owner mint a champion to itself without a signature, but it takes no holder's NFTs, so it does not replace the holders' swap.
- Ruled out: a rated issue: the recovery forwards all gas (OpenZeppelin ECDSA), and the contract holds 1,137 Howlerz and 1,129 Prey NFTs that no function sends out, which is by design and not an EIP-8151 effect.
- Ruled out: an open question of use: the swaps have been idle since late 2023 (the contract held 1,134 Howlerz at block 18,250,000 and 1,137 at 18,500,000, the same as at the pinned block; the Prey held is unchanged since block 19,000,000), while the signer key stays live (nonce 58 at block 21,000,000, 59 at the block).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
