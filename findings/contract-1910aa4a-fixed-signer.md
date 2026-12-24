---
id: contract-1910aa4a-fixed-signer
format: 2
title: Cheetah attribute claims stop if the fixed signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, token holders lose the attribute claim and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1910aa4a93c29f064840849f836074233661958f'
  code: bytecode
  code_url: https://etherscan.io/address/0x1910aa4a93c29f064840849f836074233661958f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x677c42581b8a76722bb882e45f7eb7eef58b1415'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Before moving the attribute signer's account to real code, deploy a contract whose signer can be replaced.
evidence_level: bytecode
checks:
- id: signer-const
  bytecode: '0x1910aa4a93c29f064840849f836074233661958f'
  has: 73af3f56abc2063fd1cadcb55044b45b76b031d28b
  says: the signer address is a constant pushed in the runtime code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-sig
  call: '0x1910aa4a93c29f064840849f836074233661958f'
  data: '0xa0f091f9000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Invalid signature
  says: any sender reaches the signer comparison, and a signature from another key is refused
  for:
  - evidence-1
  - justification
  - notes
  - what
- id: claimed-msg
  bytecode: '0x1910aa4a93c29f064840849f836074233661958f'
  has: 4368656574616820616c726561647920636c61696d656421
  says: the code refuses a cheetah already claimed
  for:
  - what
- id: claim-fn
  bytecode: '0x1910aa4a93c29f064840849f836074233661958f'
  has: 746f6b656e4964732c20746f6b656e4174747269627574657341727261792c20
  says: the signed function takes tokenIds, tokenAttributesArray and signatures
  for:
  - what
- id: no-upgrade
  selector: '0x1910aa4a93c29f064840849f836074233661958f'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo function
  for:
  - action
  - justification
- id: no-upgrade-call
  selector: '0x1910aa4a93c29f064840849f836074233661958f'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the contract has no upgradeToAndCall function
  for:
  - action
  - justification
- id: signer-code
  code: '0xaf3f56abc2063fd1cadcb55044b45b76b031d28b'
  is: empty
  says: the signer account has no code
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0xaf3f56abc2063fd1cadcb55044b45b76b031d28b'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-1910aa4a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The live DuneDiamond attribute facet (unverified): the claim function 0xa0f091f9, open to anyone,
    records a cheetah''s attributes once and only with a signature recovering to key 0xaf3f56ab, a constant in the
    code; no function changes the signer or upgrades it, no ERC-1271 path, and the recovery gets all remaining gas.
    Re-rated from HIGH to INFORMATIONAL (PQ-17, migration notice): claims stop only if that key''s account takes
    real code; the key has no code and nonce 0. Not paused, no ETH held. The refuter agrees; no correction to the
    author''s draft.'
- who: "reader-18"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and header fact holds on the node. The bytecode checks show the claim function accepts only a signature recovering to a key constant in the code, with no setter, upgrade or ERC-1271 path, and that key has no code: a migration notice (INFORMATIONAL, PQ-17)."
  claims: "269b02dc0f951cdcac68d4ea8a4e48e0dd06f481b4b11573a719a7ceadeeccf0"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: token holders hold the key's signature and lose the attribute claim; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "76edd30125ad64fa2ddb276a0fbb00a8a720dc9843ea3aa226f363018e8bde6f"
related: []
---

## What happens

This cheetah contract records a token's attributes once, only with a signature from one key written into its code. If that key's account takes real code, the claims revert. Token holders cannot make it vouch. The key's account has no code and has never sent a transaction.

## Evidence

- The [contract code](https://etherscan.io/address/0x1910aa4a93c29f064840849f836074233661958f#code) compares each recovered signer with one fixed address and reverts with "Invalid signature" otherwise.
- The [signer account](https://etherscan.io/address/0xaf3f56abc2063fd1cadcb55044b45b76b031d28b) has no code and a transaction count of zero.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selector 0xa0f091f9 takes (uint256[] tokenIds, uint256[] tokenAttributesArray, bytes[] signatures), requires equal lengths, and for each entry hashes (tokenId, attributes) with the eth_sign prefix, recovers the signer through OpenZeppelin ECDSA (the ecrecover precompile, called with all remaining gas), and compares it with the constant 0xaf3f56abc2063fd1cadcb55044b45b76b031d28b pushed at 0x1218; a mismatch reverts "Invalid signature". It then refuses a token already claimed ("Cheetah already claimed!") and stores the attribute fields. The call is open to any sender: an eth_call from 0x...dEaD with a foreign signature reaches the comparison and reverts "Invalid signature". The code has no DELEGATECALL and no upgrade selector, so the constant cannot change. Amended text: token holders send the key's signature and lose the attribute claim when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the only external calls are an ownerOf staticcall and one call with selector 0x998fa08b in the unbind path; no 0x1626ba7e or 0x20c13b0b in the code.
- Ruled out: an owner path that sets the same attributes: the owner-only functions 0xa548d7bd and 0x365b69f8 write staking-time and oil mappings under another storage base, not the claimed-attributes mapping (read from the disassembly).
- Ruled out: a fixed gas amount: the precompile is called with GAS (all remaining gas), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: path closed: paused() is false at the block and the call reaches the signature comparison.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
