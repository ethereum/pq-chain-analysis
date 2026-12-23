---
id: bridgehead-78608813-rotate-signer-before-migrating
format: 2
title: Crypto stamp bridge signers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Exits stop counting a signer whose account takes real code; the control key can swap signers by a
  direct call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x78608813de5852bbec6a07116026b369ebe18c47'
  name: BridgeHead
  code: verified
  code_url: https://etherscan.io/address/0x78608813de5852bbec6a07116026b369ebe18c47#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Add a replacement signer with setAllowedSigners before the current signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x78608813de5852bbec6a07116026b369ebe18c47'
  file: BridgeHead.sol
  line: 1868
  has: address signer = ECDSA.recover(hash, _signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: allowed
  source: '0x78608813de5852bbec6a07116026b369ebe18c47'
  file: BridgeHead.sol
  line: 1869
  has: require(allowedSigner[signer]
  says: the recovered address must be an allowed signer
  for:
  - evidence-1
  - justification
  - what
- id: minsig
  call: '0x78608813de5852bbec6a07116026b369ebe18c47'
  fn: minSignatures()(uint256)
  is: '1'
  says: one signature is enough at the block
  for:
  - what
- id: signer-on
  call: '0x78608813de5852bbec6a07116026b369ebe18c47'
  fn: allowedSigner(address)(bool)
  args:
  - '0xa09f50ad96197214153a338171af959504f8cb6e'
  is: 'true'
  says: the signer recovered in a recent exit is allowed
  for:
  - what
- id: setter
  source: '0x78608813de5852bbec6a07116026b369ebe18c47'
  file: BridgeHead.sol
  lines:
  - 1749
  - 1752
  has: onlyBridgeControl
  says: setAllowedSigners sets or clears signers and only the control key may call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: control
  call: '0x78608813de5852bbec6a07116026b369ebe18c47'
  fn: bridgeControl()(address)
  is: '0x08101aaddb92c015cc317a9f6f5eba5bff09e3f1'
  says: the control key is this account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ctrl-eoa
  code: '0x08101aaddb92c015cc317a9f6f5eba5bff09e3f1'
  is: empty
  says: the control key has no code
  for:
  - action
  - evidence-2
- id: deposit
  source: '0x78608813de5852bbec6a07116026b369ebe18c47'
  file: BridgeHead.sol
  line: 1839
  has: safeTransferFrom(msg.sender, bridgeData.getAddress("tokenHolder")
  says: users deposit their own tokens into the bridge's token holder
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-78608813, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Crypto stamp bridge signers must be replaced before moving to real code. The bridge head releases
    a bridged token when one allowed signer''s ECDSA signature approves the exit message. A signer whose account
    moves to real code stops counting; an EIP-7702 delegation keeps working. The bridge''s control key can replace
    signers by a direct call. Add a replacement signer with setAllowedSigners before the current signer''s account
    moves to real code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight
    rule): whose set to null (no check shows whose money it is).'
related: [bridgehead-78608813-sender-gas-limits]
---

## What happens

The bridge head releases a bridged token when one allowed signer's ECDSA signature approves the exit message. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. The bridge's control key can replace signers by a direct call.

## Evidence

- [processExitData](https://etherscan.io/address/0x78608813de5852bbec6a07116026b369ebe18c47#code) recovers each signature with ECDSA and requires the recovered address to be an allowed signer.
- [setAllowedSigners](https://etherscan.io/address/0x78608813de5852bbec6a07116026b369ebe18c47#code) is callable only by the bridge's control key, an account without code that has sent 20 transactions.

## Reviewer notes

### Mechanism

processExitData (BridgeHead.sol lines 1852-1878) needs at least minSignatures signatures (1 at the block), rebuilds the signed hash, recovers each signer with ECDSA.recover and requires allowedSigner[signer] and ascending signer order. There is no ERC-1271 path. On a match it runs the payload against itself (exitERC721 or exitERC1155Batch, which are onlySelfOrBC). allowedSigner is a mapping set by setAllowedSigners, restricted to the address bridgeData.getAddress('bridgeControl'), which is an account without code at the block. The recovered signer in the last 90 days (0xa09f...cb6e) is allowed at the block, has no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for signers with code: processExitData has none (lines 1865-1869).
- Ruled out: A direct path without signature: exitERC721 and exitERC1155Batch are onlySelfOrBC, so the control key can release tokens itself; nobody else can. Exits by signature then stop but the control key still exits.
- Ruled out: Other allowed signers: the mapping cannot be listed without event logs; the card says only that signers whose accounts take real code stop counting.
- Ruled out: A replay of tx 0x26e49c7b... (one signature, gas limit 232,572, 226,639 used today) reverts under EIP-8151 alone at 226,535 gas with the signer unchanged. It looks like a sender gas-limit effect (PQ-18); the dossier has no run with more gas, so it is not cited here and the reader should settle it as a separate finding.
- Ruled out: Holdings: the bridge head holds no ETH; the deposited tokens sit in a separate token holder contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
