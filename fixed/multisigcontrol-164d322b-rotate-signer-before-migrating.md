---
id: multisigcontrol-164d322b-rotate-signer-before-migrating
format: 2
title: Vega validators' multisig stops counting signers that move to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signers can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x164d322b2377c0fddb73cd32f24e972a7d9c72f9'
  name: MultisigControl
  project: vega-protocol
  code: verified
  code_url: https://etherscan.io/address/0x164d322b2377c0fddb73cd32f24e972a7d9c72f9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a validator's key with remove_signer and add_signer before that validator's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x164d322b2377c0fddb73cd32f24e972a7d9c72f9'
  file: MultisigControl.sol
  line: 211
  has: address recovered_address = ecrecover(message_hash, v, r, s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x164d322b2377c0fddb73cd32f24e972a7d9c72f9'
  file: MultisigControl.sol
  line: 213
  has: if(signers[recovered_address] && !has_signed[message_hash][recovered_address]){
  says: a recovered address counts only if it is a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x164d322b2377c0fddb73cd32f24e972a7d9c72f9'
  file: MultisigControl.sol
  line: 219
  has: return ((uint256(sig_count) * 1000) / (uint256(signer_count))) > threshold;
  says: the share of signers that signed, in thousandths, must exceed the threshold
  for:
  - what
- id: count
  call: '0x164d322b2377c0fddb73cd32f24e972a7d9c72f9'
  fn: get_valid_signer_count()(uint8)
  is: 13
  says: 13 signers are stored
  for:
  - what
- id: threshold
  call: '0x164d322b2377c0fddb73cd32f24e972a7d9c72f9'
  fn: get_current_threshold()(uint16)
  is: 667
  says: the threshold is 667 thousandths, two thirds
  for:
  - what
- id: add
  source: '0x164d322b2377c0fddb73cd32f24e972a7d9c72f9'
  file: MultisigControl.sol
  lines:
  - 146
  - 153
  has: require(verify_signatures(signatures, message, nonce), "bad signatures");
  says: add_signer adds a signer when the current signers sign it
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0x164d322b2377c0fddb73cd32f24e972a7d9c72f9'
  file: MultisigControl.sol
  lines:
  - 161
  - 168
  has: signers[old_signer] = false;
  says: remove_signer removes a signer when the current signers sign it
  for:
  - action
  - evidence-2
  - justification
- id: team
  source: '0x164d322b2377c0fddb73cd32f24e972a7d9c72f9'
  file: MultisigControl.sol
  line: 106
  has: /// @author Vega Protocol
  says: the verified source names Vega Protocol as its author
  for:
  - project
  - what
- id: purpose
  source: '0x164d322b2377c0fddb73cd32f24e972a7d9c72f9'
  file: MultisigControl.sol
  line: 107
  has: This contract enables validators, through a multisignature process, to run functions on contracts by consensus
  says: the contract lets validators run functions on other contracts by multisignature
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x164d322b2377c0fddb73cd32f24e972a7d9c72f9'
  is: 0
  says: the address holds no ETH
  for:
  - notes
- id: pool-old
  logs: '0xf0f0fcda832415b935802c6dad0a6da2c7eaed8f'
  topic: '0x1143e675ad794f5bd81a05b165b166be3a4e91f17d065f08809d88cefbd65406'
  from: 13572047
  to: 13572047
  has: 164d322b2377c0fddb73cd32f24e972a7d9c72f9
  says: Vega's asset pool set this multisig as its signer check at block 13,572,047
  for:
  - notes
- id: pool-new
  logs: '0xf0f0fcda832415b935802c6dad0a6da2c7eaed8f'
  topic: '0x1143e675ad794f5bd81a05b165b166be3a4e91f17d065f08809d88cefbd65406'
  from: 15345959
  to: 15345959
  has: dd2df0e7583ff2acfed5e49df4a424129ca9b58f
  says: the asset pool switched to another multisig at block 15,345,959
  for:
  - notes
- id: pool-now
  call: '0xf0f0fcda832415b935802c6dad0a6da2c7eaed8f'
  fn: multisig_control_address()(address)
  is: '0xdd2df0e7583ff2acfed5e49df4a424129ca9b58f'
  says: at the block the asset pool trusts the other multisig, not this one
  for:
  - notes
- id: sig-a
  code: '0x7e8e08f2991dfd6e8e142f5d5219eca44900ec9b'
  is: empty
  says: a signer with 59 transactions has no code
  for:
  - notes
- id: sig-b
  code: '0xad3eb716a9c4b7ea98b175f4ca73ad01289104b0'
  is: empty
  says: a signer with 27 transactions has no code
  for:
  - notes
- id: sig-a-valid
  call: '0x164d322b2377c0fddb73cd32f24e972a7d9c72f9'
  fn: is_valid_signer(address)(bool)
  args:
  - '0x7e8e08f2991dfd6e8e142f5d5219eca44900ec9b'
  is: true
  says: it is a signer at the block
  for:
  - notes
- id: sig-b-valid
  call: '0x164d322b2377c0fddb73cd32f24e972a7d9c72f9'
  fn: is_valid_signer(address)(bool)
  args:
  - '0xad3eb716a9c4b7ea98b175f4ca73ad01289104b0'
  is: true
  says: it is a signer at the block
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
- who: reader-125, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Vega MultisigControl counts a signature only when ecrecover returns one of its stored signers
    (13 at block 26,438,999, threshold 667/1000, so 9 needed), with no ERC-1271 path; add_signer and remove_signer
    themselves need a quorum. A signer moving to real code stops counting: a migration notice, INFORMATIONAL, PQ-17
    (was LOW); the current signers replace a key first. Resolution of the refuter''s two unsettled points: (1) key
    state: an explorer survey of the multisig''s events gives 14 additions and one removal, and every one of the
    13 signers has no code at the block; I added code and is_valid_signer checks for two active ones. (2) rechecked
    signatures: Vega''s asset pool trusted this multisig from block 13,572,047 and switched to 0xdd2df0e7583ff2acfed5e49df4a424129ca9b58f
    at 15,345,959 (logs checks, and a call at the block); no contract that still relies on it was found, so no withdrawal
    bundle a user holds is checked here, and the card stays a notice. Project slug from the @author line; I ask
    the lead to confirm it.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify_signatures (MultisigControl.sol:211-219) counts only ecrecover results in signers; add/remove_signer rotate keys by quorum; 13 signers, threshold 667 read at the block"
  claims: "ab22628f36578baea53de30b2a9db0e5b0063f4151ce9a77790007cde8a9cf67"
related: []
---

## What happens

Vega's MultisigControl lets its validators approve actions on other contracts when enough of them sign with ECDSA. It lists 13 signers and needs more than two thirds of them to sign. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [verify_signatures](https://etherscan.io/address/0x164d322b2377c0fddb73cd32f24e972a7d9c72f9#code) recovers each signature with ecrecover and counts it only if the address is a stored signer.
- [add_signer and remove_signer](https://etherscan.io/address/0x164d322b2377c0fddb73cd32f24e972a7d9c72f9#code) change the signer set when the current signers sign the change.

## Reviewer notes

### Mechanism

verify_signatures (lines 178-220) splits the bundle into 65-byte signatures, recovers each with ecrecover over keccak256(abi.encode(message, msg.sender)), and counts the recovered address once if signers[addr] is true. It returns true when sig_count*1000/signer_count exceeds threshold. At block 26,438,999 signer_count is 13 and threshold 667, so 9 of 13 are needed. add_signer (146-153), remove_signer (161-168) and set_threshold (132-138) each require verify_signatures over their own message, so the current signers replace a key. Under EIP-8151 a signer whose account has real code recovers to nothing, which is not a signer (is_valid_signer(0) is false), so its signature stops counting; with enough such signers no quorum is reached and nothing, including a rotation, passes.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: verify_signatures has none (lines 178-220).
- Ruled out: a direct path without signatures: every state-changing function calls verify_signatures; there is no owner (owner() does not answer) and the contract is not a proxy.
- Ruled out: a fixed gas amount: ecrecover is called with Solidity's built-in, which forwards all gas (line 211).
- Ruled out: funds at stake here: the address holds 0 ETH. Vega's asset pool trusted this multisig from block 13,572,047 and moved to 0xdd2df0e7583ff2acfed5e49df4a424129ca9b58f at block 15,345,959, which it reads at the block; an explorer survey of this multisig's events shows 14 SignerAdded and one SignerRemoved, leaving 13 signers, all of them accounts with no code at the block. No contract that still relies on it was found, so no withdrawal bundle a user holds is checked here: not a rechecked signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its own signers' quorum changes its signer set, which is no update path.
- 2026-12-28: re-read: Vega's asset pool moved to another multisig at block 15,345,959 and nothing found relies on this one, so only its own signers lose: covered, and it returns to fixed/.
