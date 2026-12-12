---
id: tsuna-112744cd-rotate-signer-before-migrating
format: 2
title: Tsuna mint signer must be replaced if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints are closed; reopened, they fail only if the signer's account takes real code, and the
  owner can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x112744cd64ff7efadb004807292bb685aea15ca5'
  name: Tsuna
  code: verified
  code_url: https://etherscan.io/address/0x112744cd64ff7efadb004807292bb685aea15ca5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x98dfa3385e4d5bdbb9bf27c271e491ba95636993'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Replace the signer with updateSigner if its account takes real code, before reopening a signed mint phase.
evidence_level: source
checks:
- id: recover
  source: '0x112744cd64ff7efadb004807292bb685aea15ca5'
  file: src/Tsuna.sol
  line: 136
  has: return signer == data.toEthSignedMessageHash().recover(signature);
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: use-v2
  source: '0x112744cd64ff7efadb004807292bb685aea15ca5'
  file: src/Tsuna.sol
  line: 46
  has: _isValidSignature(signature, msg.sender, 1)
  says: mintV2 requires the signature check
  for:
  - evidence-1
  - what
- id: use-v1
  source: '0x112744cd64ff7efadb004807292bb685aea15ca5'
  file: src/Tsuna.sol
  line: 70
  has: _isValidSignature(signature, msg.sender, 2)
  says: mintV1 requires the signature check
  for:
  - evidence-1
  - what
- id: gate-v2
  source: '0x112744cd64ff7efadb004807292bb685aea15ca5'
  file: src/Tsuna.sol
  line: 42
  has: require(phase == 1, "Invalid phase");
  says: mintV2 is open only in phase 1
  for:
  - evidence-2
  - what
- id: gate-v1
  source: '0x112744cd64ff7efadb004807292bb685aea15ca5'
  file: src/Tsuna.sol
  line: 67
  has: require(phase == 2, "Invalid phase");
  says: mintV1 is open only in phase 2
  for:
  - evidence-2
  - what
- id: setphase
  source: '0x112744cd64ff7efadb004807292bb685aea15ca5'
  file: src/Tsuna.sol
  lines:
  - 99
  - 101
  has: function setPhase(uint256 _phase) external onlyOwner {
  says: the owner sets the phase
  for:
  - evidence-2
  - justification
  - what
- id: rotate
  source: '0x112744cd64ff7efadb004807292bb685aea15ca5'
  file: src/Tsuna.sol
  lines:
  - 112
  - 115
  has: signer = _signer;
  says: updateSigner (onlyOwner) replaces the signer with any nonzero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: phase
  call: '0x112744cd64ff7efadb004807292bb685aea15ca5'
  fn: phase()(uint256)
  is: '0'
  says: 'the phase is 0: neither signed mint is open'
  for:
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x112744cd64ff7efadb004807292bb685aea15ca5'
  fn: signer()(address)
  is: '0xf8e8cf9116f91d3ec574a3af417462f9e16fb585'
  says: the stored signer key
  for:
  - what
- id: signer-eoa
  code: '0xf8e8cf9116f91d3ec574a3af417462f9e16fb585'
  is: empty
  says: the signer's account has no code
  for:
  - what
- id: owner
  call: '0x112744cd64ff7efadb004807292bb685aea15ca5'
  fn: owner()(address)
  is: '0x98dfa3385e4d5bdbb9bf27c271e491ba95636993'
  says: the owner that can set the phase and the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x98dfa3385e4d5bdbb9bf27c271e491ba95636993'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: owner-live
  nonce: '0x98dfa3385e4d5bdbb9bf27c271e491ba95636993'
  is: 25
  says: the owner has sent 25 transactions and is not a dead address
  for:
  - action
  - what
- id: cap-v2
  call: '0x112744cd64ff7efadb004807292bb685aea15ca5'
  fn: V2_CAP()(uint256)
  is: '5666'
  says: the phase 1 cap
  for:
  - what
- id: cap-max
  call: '0x112744cd64ff7efadb004807292bb685aea15ca5'
  fn: MAX_SUPPLY()(uint256)
  is: '6777'
  says: the overall cap
  for:
  - what
- id: minted
  call: '0x112744cd64ff7efadb004807292bb685aea15ca5'
  fn: totalSupply()(uint256)
  is: '849'
  says: 849 tokens exist, far below both caps
  for:
  - what
- id: signer-nonce
  nonce: '0xf8e8cf9116f91d3ec574a3af417462f9e16fb585'
  is: 0
  says: the signer key has never sent a transaction; it only signs off chain
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-112744cd, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: Tsuna mintV2/mintV1 check one stored signer; closed at phase 0, live owner
    can setPhase and updateSigner; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Tsuna mint signer must be replaced if its account takes real code: all 17 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers this"
  claims: "c44b8c6af60613e3bb8f47de33ff2dd9bc8bf8e400e0b3dcb318ad70b991f2a9"
related: []
---

## What happens

Tsuna's allowlist mints accept a buyer only with an ECDSA signature from one stored signer key. Both are closed now; the owner can reopen them by setting the phase. If the signer's account takes real code, they fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x112744cd64ff7efadb004807292bb685aea15ca5#code) recovers each mint signature with ECDSA and compares it with the stored signer.
- The [owner](https://etherscan.io/address/0x98dfa3385e4d5bdbb9bf27c271e491ba95636993) can set a new signer and the phase; the phase is 0, where neither signed mint is open.

## Reviewer notes

### Mechanism

mintV2 (phase 1, lines 41-53) and mintV1 (phase 2, lines 66-77) call _isValidSignature (lines 130-137), which hashes the caller and phase, applies the Ethereum signed-message prefix, recovers with OpenZeppelin ECDSA and compares the result with the stored signer. signer is 0xf8e8...b585, an account with no code and nonce 0. phase is 0, so both signed mints revert; setPhase (lines 99-101, onlyOwner) reopens them. The owner 0x98df...6993 is an account with no code and nonce 25, so it can still act. Caps leave room: 849 minted against V2_CAP 5,666 and MAX_SUPPLY 6,777 (no burn function, so totalSupply equals the minted count); the per-wallet counter (aux) limits each buyer only. updateSigner (lines 112-115, onlyOwner) replaces the signer with any nonzero address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _isValidSignature compares the ECDSA result only (line 136).
- Ruled out: a path closed for good: the owner is a live account with no code and setPhase can reopen both signed mints; the supply caps are far from reached.
- Ruled out: a direct path without a signature: mintPublic (lines 55-64) mints in phase 1 without a signature at the public price, but phase 2's mintV1 has none; the owner's mintVault mints only to the vault.
- Ruled out: a rated issue: the recovery goes through the Solidity ecrecover call with all gas forwarded, and no signature already held by another party is checked later; nothing here breaks unless the signer's account takes real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
