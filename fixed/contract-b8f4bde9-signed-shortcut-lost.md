---
id: contract-b8f4bde9-signed-shortcut-lost
format: 2
title: Signed vault calls stop for signers whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed path is lost when a signer's account takes real code; the direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8f4bde913a77f9ddffa2b80fea2de77898cef7f'
  name: contextmanager
  code: verified
  code_url: https://eth.blockscout.com/address/0xb8f4bde913a77f9ddffa2b80fea2de77898cef7f?tab=contract
  copies: 160
  family: a40622b021c9c1c676c894272ff7010a
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users who sign vault calls to call runWithContext themselves once their accounts take real code.
evidence_level: source
checks:
- id: targets
  call: '0xb8f4bde913a77f9ddffa2b80fea2de77898cef7f'
  fn: getApprovedTargets()(address[])
  is:
  - '0xEf53663BB775a51181f04d590F88FC38d6bd5751'
  - '0x040f1f8005E6D2B364aD649132dCD2576Ecc6aCb'
  - '0x322baD1Db4a990117678dc6F04FdF1F86E9b6eee'
  - '0x21B4C9fF110CDDC1DE44e54b3F6450397Cc2a9D0'
  - '0x97138271213F097a9c03EF41B6FC6913c5b59042'
  - '0x34b794F093ab8710Ec5C90Cc988B5c3E0CCe5B54'
  says: six target contracts are approved at the block, so the contract is initialized and in use
  for:
  - what
- id: vault
  call: '0xef53663bb775a51181f04d590f88fc38d6bd5751'
  fn: name()(string)
  is: stcUSD fixed rate looping
  says: the first approved target is the vault named stcUSD fixed rate looping
  for:
  - what
- id: authority
  call: '0xb8f4bde913a77f9ddffa2b80fea2de77898cef7f'
  fn: authority()(address)
  is: '0xB7AaA1fC06A1d5580bBcAda82b68FA675dBdAb44'
  says: an access manager is set as the authority
  for:
  - notes
- id: setup
  bytecode: '0xb8f4bde913a77f9ddffa2b80fea2de77898cef7f'
  has: 6387ef0b87
  says: the code calls setupContext(address) on a target, which hands it the sender to act for
  for:
  - what
- id: ecrecover
  bytecode: '0xb8f4bde913a77f9ddffa2b80fea2de77898cef7f'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) and forwards all remaining gas
  for:
  - what
- id: sig-ok
  call: '0xb8f4bde913a77f9ddffa2b80fea2de77898cef7f'
  data: '0xd74f00390000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000008baf6c1c4e75867f3d33159fde71c47fc7145da0000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ef53663bb775a51181f04d590f88fc38d6bd575100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000415dd95303a8b45edc188e6a67b9fd0d2687c962b0c03accd5646b9148368cb2ae6549b0f99e446aea74d1235f50cac66dc86e6edb1d08341db388aa7094d3d79a1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: a call signed by a fresh key 0x8baf6c1c4e75867f3d33159fde71c47fc7145da0, naming that key, runs on the vault
  for:
  - evidence-1
  - what
  - whose
- id: sig-wrong
  call: '0xb8f4bde913a77f9ddffa2b80fea2de77898cef7f'
  data: '0xd74f0039000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ef53663bb775a51181f04d590f88fc38d6bd575100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000415dd95303a8b45edc188e6a67b9fd0d2687c962b0c03accd5646b9148368cb2ae6549b0f99e446aea74d1235f50cac66dc86e6edb1d08341db388aa7094d3d79a1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: 'the same signature naming another sender reverts with InvalidSignature(): the recovered address must equal
    the named sender'
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xb8f4bde913a77f9ddffa2b80fea2de77898cef7f'
  has: 631626ba7e
  absent: true
  says: the code never pushes the ERC-1271 isValidSignature selector, so a signer with code is not asked another
    way
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0xb8f4bde913a77f9ddffa2b80fea2de77898cef7f'
  has: 6320c13b0b
  absent: true
  says: nor the legacy ERC-1271 selector
  for:
  - evidence-1
- id: direct
  call: '0xb8f4bde913a77f9ddffa2b80fea2de77898cef7f'
  data: '0x6955cebb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ef53663bb775a51181f04d590f88fc38d6bd575100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: runWithContext runs the same vault call for an arbitrary caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: direct-open
  call: '0xb8f4bde913a77f9ddffa2b80fea2de77898cef7f'
  data: '0x6955cebb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x14265e42'
  says: runWithContext from an arbitrary caller reaches its own EmptyArrayNotAllowed() check, not an access check
  for:
  - action
  - evidence-2
  - justification
- id: no-upgrade
  selector: '0xb8f4bde913a77f9ddffa2b80fea2de77898cef7f'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b8f4bde9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract (bytecode evidence, candidate) whose runWithContextAndSignature recovers
    an ECDSA signature that must equal the named sender, while runWithContext runs the same calls for the caller
    directly. A signer whose account takes real code loses only the signed path: a migration notice under PQ-19,
    INFORMATIONAL (re-rated from the study''s LOW). The match to IPOR Fusion''s ContextManager rests on selectors
    only, so the card names no project. Activity is left empty, because the dossier''s row and use leads disagree.
    159 other addresses run the same code. The refuter agreed on every part and attempt; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sig-ok/sig-wrong show runWithContextAndSignature needs the recovered signer to equal the sender, no 1271 selector; direct shows runWithContext runs the same vault call for any caller"
  claims: "dca8811a1b8472baf660b4355fdc7a242bf8e1a0f18bcac74b4be16e5054d844"
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 11 checks pass and back every part of the card; PQ-19 migration-notice shape is right; no duplicate section hits; path state stated (signed path lost, direct path works)."
  claims: "dca8811a1b8472baf660b4355fdc7a242bf8e1a0f18bcac74b4be16e5054d844"
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Corrected card: all 11 checks pass and back every part; both header facts now match the node reads (name contextmanager, code verified on Blockscout); no duplicate hits; path state stated."
  claims: "3139978583f858f201ce3d3ec9d0edf9a2370de6521849ea8df66d9433ef751a"
related: []
---

## What happens

This contract runs calls to six approved contracts, including the stcUSD fixed rate looping vault, for its caller or for a user who signs the call with ECDSA. A signer whose account takes real code loses the signed path; an EIP-7702 delegation keeps working, and direct calls still work.

## Evidence

- [runWithContextAndSignature](https://eth.blockscout.com/address/0xb8f4bde913a77f9ddffa2b80fea2de77898cef7f?tab=contract) runs a signed call only if the recovered address is the named sender and has no ERC-1271 path.
- [runWithContext](https://eth.blockscout.com/address/0xb8f4bde913a77f9ddffa2b80fea2de77898cef7f?tab=contract) runs the same calls for any caller, with no signature.

## Reviewer notes

### Mechanism

The verified source on Blockscout is partial; its readable parts match IPOR Fusion's ContextManager (runWithContext, runWithContextAndSignature, setupContext/clearContext on targets, InvalidSignature 0x8baa579f), and the ecrecover precompile call and the absent ERC-1271 selectors are read from the bytecode. runWithContextAndSignature checks expiry, recovers the signer of keccak256(abi.encodePacked(this, expirationTime, nonce, chainId, target, data)) with the ecrecover precompile (all gas forwarded), requires it to equal the named sender, bumps the sender's nonce, and calls setupContext(sender) on an approved target before the call. A fresh-key signature for a vault call succeeds by eth_call; the same signature naming another sender reverts InvalidSignature. runWithContext does the same for msg.sender with no signature and no access check (an arbitrary caller runs a vault call). Under EIP-8151 a signer with real code recovers nothing, so only its signed path fails.

### Checks

- Header facts: this address alone, at block 26,438,999; 160 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a fixed gas amount: the ecrecover call forwards all remaining gas (GAS before STATICCALL).
- Ruled out: an unused implementation: this address is initialized itself, with an authority and six approved targets at the block.
- Ruled out: a rated issue: a signature is used in the same call that checks it, and no replay of this family is listed.
- Ruled out: 159 other addresses run the same code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: reader-74 sample (#1701): the name and the verified source read on Blockscout are filled in, so the card no longer calls the code unverified; claims unchanged.
