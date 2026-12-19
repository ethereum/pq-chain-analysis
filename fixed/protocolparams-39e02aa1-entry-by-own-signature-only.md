---
id: protocolparams-39e02aa1-entry-by-own-signature-only
format: 2
title: Challengers cannot register an operation key whose account has real code
status: confirmed
severity: INFORMATIONAL
justification: Only a new key that has moved to real code is refused; nothing the contract or its users hold is
  affected.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39e02aa1dbf55a7fdd70f2d6f64fe24293e82cf8'
  name: ProtocolParams
  code: verified
  code_url: https://etherscan.io/address/0x7ff7f17b537d01cedcb08686b6ad1b4c11053c3f#code
  proxy_of: '0x7ff7f17b537d01cedcb08686b6ad1b4c11053c3f'
  copies: 2
  family: be86c7a1d5f327917c62433970ddd8b3
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Tell challengers to register each new operation key before its account takes real code; an EIP-7702 delegation
  still works.
evidence_level: source
checks:
- id: gate
  source: '0x7ff7f17b537d01cedcb08686b6ad1b4c11053c3f'
  file: src/protocol/ProtocolParams.sol
  lines:
  - 228
  - 229
  has: function setOperationEthKey(address newOpEthKey, bytes calldata ethPopSignature) external { _requireCurrentUcAdmin(msg.sender);
  says: setOperationEthKey is open to the caller only after the roster check, and has no pause modifier
  for:
  - what
- id: member
  source: '0x7ff7f17b537d01cedcb08686b6ad1b4c11053c3f'
  file: src/protocol/ProtocolParams.sol
  line: 304
  has: if (current[i].ethAddress == caller) return;
  says: the caller must be listed in the latest universal-challenger roster
  for:
  - what
- id: pop
  source: '0x7ff7f17b537d01cedcb08686b6ad1b4c11053c3f'
  file: src/protocol/ProtocolParams.sol
  line: 232
  has: if (!EthProofOfPossession.verify(newOpEthKey, msg.sender, "", ethPopSignature)) {
  says: the new key must give a proof-of-possession signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x7ff7f17b537d01cedcb08686b6ad1b4c11053c3f'
  file: src/protocol/lib/EthProofOfPossession.sol
  line: 41
  has: return ECDSA.recover(ethSignedHash, signature) == newOpEthKey;
  says: the proof is an ECDSA recovery compared with the new key itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: write
  source: '0x7ff7f17b537d01cedcb08686b6ad1b4c11053c3f'
  file: src/protocol/ProtocolParams.sol
  line: 240
  has: _ucOpEthKeyVersions[msg.sender][newVersion] =
  says: the key is stored only after the signature check, in the only function that writes operation-ETH keys
  for:
  - action
  - evidence-1
  - what
- id: default
  source: '0x7ff7f17b537d01cedcb08686b6ad1b4c11053c3f'
  file: src/protocol/ProtocolParams.sol
  line: 223
  has: if (latest == 0) return ucAdmin;
  says: until a challenger rotates, its operation-ETH key is its own address
  for:
  - notes
- id: roster-admin
  source: '0x7ff7f17b537d01cedcb08686b6ad1b4c11053c3f'
  file: src/protocol/ProtocolParams.sol
  line: 156
  has: function addUniversalChallengersVersion(BTCVaultTypes.AddressBTCKeyPair[] calldata challengers) external
    onlyAdmin {
  says: only the protocol admin replaces the roster, with no signature
  for:
  - notes
- id: bip340
  source: '0x7ff7f17b537d01cedcb08686b6ad1b4c11053c3f'
  file: src/protocol/lib/helpers/BIP340Utils.sol
  lines:
  - 40
  - 41
  has: address rvh = ecrecover(sp, 27, bytes32(px), ep); return rvh == exp;
  says: the BTC-key proof uses ecrecover as curve arithmetic against an address computed from the signature
  for:
  - notes
- id: roster
  call: '0x39e02aa1dbf55a7fdd70f2d6f64fe24293e82cf8'
  fn: getCurrentUniversalChallengers()((address,bytes32)[])
  is:
  - - '0xb1964144b080d36d90adf8fec1eceae05d291273'
    - '0xbe6506a857a2f5d77a386af943aafb574dbbcbcd708027b4d256c6caa7b00440'
  says: one universal challenger is listed at the block, who can call setOperationEthKey
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-39e02aa1, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ProtocolParams: a listed universal challenger sets a new operation key only with an ECDSA proof
    that recovers to that key, and no other function writes it; one challenger is listed, so the path is live. Re-rated
    from LOW to INFORMATIONAL (PQ-21), a migration notice; confirmed. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setOperationEthKey stores a key only if an ECDSA proof recovers to it (pop, recover, write); one challenger is listed so the path is live (roster)"
  claims: "84348e6d10c078ba3964a53fdad3b0a690d8e8120c974ba36d7f04e17587adf1"
related: []
---

## What happens

This registry lets each listed universal challenger set a new operation key, and the new key must sign for itself with ECDSA. Under the change, a key whose account has real code can no longer be set; an EIP-7702 delegation still can. One challenger is listed at the block, so the path is live.

## Evidence

- [setOperationEthKey](https://etherscan.io/address/0x7ff7f17b537d01cedcb08686b6ad1b4c11053c3f#code) sets a new operation key only if an ECDSA signature recovers to that key.

## Reviewer notes

### Mechanism

The proxy runs ProtocolParams. setOperationEthKey (ProtocolParams.sol, lines 228-243) first requires the caller to be in the latest universal-challenger roster (_requireCurrentUcAdmin, line 304), then calls EthProofOfPossession.verify (line 232), which hashes an EIP-191 message bound to the new key, the caller, this contract and the chain id and requires ECDSA.recover to return the new key (EthProofOfPossession.sol, line 41). Only then is the key stored as the challenger's next operation-ETH key version (line 240). This is the only writer of those versions; until a challenger rotates, its operation key is its own address (line 223). The roster is replaced only by the protocol admin (addUniversalChallengersVersion, line 156, onlyAdmin), with no signature. Under EIP-8151 the recovery returns nothing for a new key whose account has real code, so such a key cannot be registered; a challenger whose own account takes real code can still call and register another key that has no real code. The function carries no pause modifier.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a direct way to set an operation-ETH key without the key's signature: setOperationEthKey is the only function that writes _ucOpEthKeyVersions (line 240), and it always checks the signature (line 232).
- Ruled out: the operation-BTC key path (setOperationBtcKey): it verifies BIP-322/BIP-340 proofs; the BIP-340 check uses ecrecover as curve arithmetic and compares the result with an address computed from the signature's R point (BIP340Utils.sol, lines 40-41), not with any account, so account code plays no part.
- Ruled out: a pause or freeze guard on the signed path: setOperationEthKey has no pause modifier (lines 228-229).
- Ruled out: the ACK signatures that operation-ETH keys give are checked by other contracts, not at this address; they are outside this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
