---
id: contract-2875e488-rotate-signer-before-migrating
format: 2
title: Pastel Peeps presale signer must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the presale signer moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2875e488533165a08a34372f876c0d892bf7c33f'
  code: bytecode
  code_url: https://etherscan.io/address/0x2875e488533165a08a34372f876c0d892bf7c33f#code
  copies: 2
  family: af0da077869126707403bdc115e0e80b
  upgradeable: 'no'
  admin: '0xd30dd4d45205ac4abd74e9015734844e1eb4bec7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: ec
  bytecode: '0x2875e488533165a08a34372f876c0d892bf7c33f'
  has: 60019060a0016020604051602081039080840390855afa
  says: a signature is recovered with the ecrecover precompile (address 1), forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x2875e488533165a08a34372f876c0d892bf7c33f'
  has: 5b90506001600160a01b0381161580159061134a575083516001600160a01b038281169116145b6113bc57
  says: the recovered address must be non-zero and equal to a stored address
  for:
  - evidence-1
  - justification
  - what
- id: owner
  bytecode: '0x2875e488533165a08a34372f876c0d892bf7c33f'
  has: 5b6009546001600160a01b03163314610be457
  says: the setter's first step requires the caller to equal the owner stored in slot 9
  for:
  - justification
- id: cfg
  bytecode: '0x2875e488533165a08a34372f876c0d892bf7c33f'
  has: 60408051606080820183526001600160a01b03881680835263ffffffff868116602080860182905291871694860185905260118054
  says: the setter packs a signer address and two times into slot 0x11
  for:
  - justification
- id: selcfg
  says: the dispatcher routes selector 0x522c698d, the owner's presale configuration function
  has: 63522c698d14
  bytecode: '0x2875e488533165a08a34372f876c0d892bf7c33f'
  for:
  - justification
- id: ownerslot
  storage: '0x2875e488533165a08a34372f876c0d892bf7c33f'
  slot: '0x9'
  is: '0x000000000000000000000000d30dd4d45205ac4abd74e9015734844e1eb4bec7'
  says: slot 9, the owner, holds 0xd30d…bec7
  for:
  - justification
- id: ownereoa
  code: '0xd30dd4d45205ac4abd74e9015734844e1eb4bec7'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: slot11
  storage: '0x2875e488533165a08a34372f876c0d892bf7c33f'
  slot: '0x11'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the presale configuration (signer, start, end) is empty
  for:
  - evidence-2
  - what
- id: notconf
  call: '0x2875e488533165a08a34372f876c0d892bf7c33f'
  data: '0x9955ec2b0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: ' presale not configured'
  says: the presale mint reverts because no presale is configured
  for:
  - evidence-2
  - what
- id: name
  call: '0x2875e488533165a08a34372f876c0d892bf7c33f'
  fn: name()(string)
  is: Pastel Peeps
  says: the contract's name is Pastel Peeps
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-2875e488, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action/title: no presale signer exists at the block (slot 0x11 zero), so ''replace that signer''
    has nothing to replace; it should say: when you set one, use a key that stays an EOA or delegation; what-3:
    should also say the contract was never launched (treasury unset so every mint reverts, nothing minted) so the
    dormancy is stated; facts/activity: card shows 0 transactions in 90 days, the old row said 2 with last 2026-10-21;
    with $0 held and truly 0 calls the AGENTS drop rule applies; I could not (the card was edited after this answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pastel Peeps presale signer must be rotated before its account takes real code. Pastel Peeps is an
    NFT drop. Its presale mint accepts a signature from the presale signer that the owner stores. A signer whose
    account moves to real code stops counting; an EIP-7702 delegation keeps working. No signer is set at the block,
    so the presale does not run. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter disagree, objections
    kept as the reader''s notes, none a failing part: action/title: no presale signer exists at the block (slot
    0x11 zero), so ''replace that signer'' has nothing to replace; it should say: when you set one, use a key that
    stays an EOA or delegation; what-3: should also say the contract was never launched (treasury unset so every
    mint reverts, nothing minted) so the dormancy is stated; facts/activity: card shows 0 transactions in 90 days,
    the old row said 2 with last 2026-10-21; with $0 held and truly 0 calls the AGENTS drop rule applies; I could
    not read calls without a wide scan. Reader (overnight rule): action emptied (the refuter found it not backed).'
related: []
---

## What happens

Pastel Peeps is an NFT drop. Its presale mint accepts a signature from the presale signer that the owner stores. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. No signer is set at the block, so the presale does not run.

## Evidence

- [The contract's code](https://etherscan.io/address/0x2875e488533165a08a34372f876c0d892bf7c33f#code) recovers a presale signature with ECDSA and compares it with the stored signer.
- [The presale mint](https://etherscan.io/address/0x2875e488533165a08a34372f876c0d892bf7c33f#readContract) reverts with "presale not configured" at the block.

## Reviewer notes

### Mechanism

The presale mint (selector 0x9955ec2b) loads the packed presale configuration from storage slot 0x11 (signer address, start time, end time), recovers the signature with ECDSA (staticcall to address 1, all gas forwarded) and requires the recovered address to be non-zero and equal to the stored signer. The presale configuration function (selector 0x522c698d, arguments address, uint32, uint32; name unknown, unverified code), owner-only (owner in slot 9), writes slot 0x11 and rejects a zero signer. Unverified code, read from the bytecode; the ecrecover site is reached from this mint only.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a path for signers with real code: the bytecode has no ERC-1271 call, no code-size branch and one ecrecover site, reached from the presale mint only.
- Ruled out: the key is unset: slot 0x11 is zero at the block, but the owner (an account without code, nonce 9) can set it with setPresaleConfig, so the path is not closed for good.
- Ruled out: a direct path: the public mint (0xa0712d68) needs no signature; it is a separate sale, and like the presale it reverts while the treasury is unset (0x61d027b3 returns zero).
- Ruled out: gas: the recovery is given all gas (GAS before STATICCALL), not a fixed amount; no sender gas-limit finding.
- Ruled out: the other address that runs the same code was not read; this card is about this address only.
- Ruled out: the comparison target (first field of the stored configuration) is read from bytecode, not verified source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
