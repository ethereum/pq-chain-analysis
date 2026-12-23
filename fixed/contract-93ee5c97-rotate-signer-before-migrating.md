---
id: contract-93ee5c97-rotate-signer-before-migrating
format: 2
title: Mint approvals stop if the signer key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x93ee5c97052beb348a0e08184c4859f9bfad731a'
  code: bytecode
  code_url: https://etherscan.io/address/0x93ee5c97052beb348a0e08184c4859f9bfad731a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb3f5444ebffc3c44ae01c022db484265248713de'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setSignerWallet with a new key before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: signer
  storage: '0x93ee5c97052beb348a0e08184c4859f9bfad731a'
  slot: '0x11'
  is: '0x00000000000000000000000053b327a86650051fcf5da5934c5681e887cd9cf4'
  says: slot 0x11 holds the signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nocode
  code: '0x53b327a86650051fcf5da5934c5681e887cd9cf4'
  is: empty
  says: the signer key's account has no code
  for:
  - evidence-2
- id: nonce0
  nonce: '0x53b327a86650051fcf5da5934c5681e887cd9cf4'
  is: 0
  says: the signer key has sent no transaction
  for:
  - evidence-2
- id: ecrec
  bytecode: '0x93ee5c97052beb348a0e08184c4859f9bfad731a'
  has: 6000600188888888604051600081526020016040526040516135cf9493929190614f20565b6020604051602081039080840390855afa
  says: the signature is recovered with a staticcall forwarding all gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x93ee5c97052beb348a0e08184c4859f9bfad731a'
  has: 6000611bc48261296f565b9050601160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16
  says: after recovery the code loads the address stored in slot 0x11
  for:
  - evidence-1
  - what
- id: eq
  bytecode: '0x93ee5c97052beb348a0e08184c4859f9bfad731a'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff1614611ca357
  says: the recovered address is compared for equality and a mismatch reverts
  for:
  - evidence-1
  - what
- id: pub
  call: '0x93ee5c97052beb348a0e08184c4859f9bfad731a'
  fn: publicMintActive()(bool)
  is: false
  says: the public mint is closed
  for:
  - what
- id: priv
  call: '0x93ee5c97052beb348a0e08184c4859f9bfad731a'
  fn: privateMintActive()(bool)
  is: false
  says: the private mint is closed
  for:
  - what
- id: setter
  bytecode: '0x93ee5c97052beb348a0e08184c4859f9bfad731a'
  has: 80601160006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: setSignerWallet writes the new key to slot 0x11
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x93ee5c97052beb348a0e08184c4859f9bfad731a'
  fn: owner()(address)
  is: '0xb3F5444ebffC3C44ae01c022Db484265248713dE'
  says: the owner is a live address
  for:
  - action
  - justification
  - what
- id: gate
  call: '0x93ee5c97052beb348a0e08184c4859f9bfad731a'
  fn: setSignerWallet(address)
  args:
  - '0x2222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: a non-owner cannot call setSignerWallet
  for:
  - action
  - justification
  - what
- id: setpub-sel
  selector: '0x93ee5c97052beb348a0e08184c4859f9bfad731a'
  fn: setPublicMintActive(bool)
  says: the contract has setPublicMintActive(bool)
  for:
  - what
- id: setpub-owner
  call: '0x93ee5c97052beb348a0e08184c4859f9bfad731a'
  data: '0x2b707c710000000000000000000000000000000000000000000000000000000000000001'
  from: '0xb3F5444ebffC3C44ae01c022Db484265248713dE'
  is: 0x
  says: setPublicMintActive(true) succeeds when the owner calls it
  for:
  - what
- id: setpub-other
  call: '0x93ee5c97052beb348a0e08184c4859f9bfad731a'
  data: '0x2b707c710000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts: true
  says: setPublicMintActive reverts for any other caller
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
- who: r-93ee5c97, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: say the owner can reopen both mints (setPublicMintActive, setPrivateMintActive), so the
    contract is dormant but restartable, not closed for good (the card was edited after this answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Enigmatic NFT (unverified, 1 of 7777 tokens minted): public and private mint each check an ECDSA
    signature against the key in slot 0x11, which only the owner''s setSignerWallet replaces (signer has no code,
    nonce 0; owner a live plain account); no ERC-1271 path; both mints closed at the block; holds about 0.47 USD:
    INFORMATIONAL PQ-17 notice, candidate (unverified, bytecode). Refuter''s one objection: the card said both mints
    are closed but not that the owner can reopen them. I corrected it: What happens now says ''both are closed now''
    and ''the owner can set a new key and can reopen either mint'', backed by three new checks (setPublicMintActive(bool)
    selector present, succeeds from the owner, reverts for another caller), the private twin untested. The owner''s
    reserve airdrop functions mint 77 tokens without a signature: in ruled-out, not on the card. whose null.'
related: []
---

## What happens

Enigmatic, an NFT, asks for a signature from one stored key in both its public and its private mint; both are closed now. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can set a new key and can reopen either mint.

## Evidence

- [The contract's code](https://etherscan.io/address/0x93ee5c97052beb348a0e08184c4859f9bfad731a#code) recovers an address from the signature and reverts unless it equals the stored key.
- [The signer key](https://etherscan.io/address/0x53b327A86650051Fcf5Da5934C5681E887CD9cf4) is an account with no code that has sent no transactions.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. mint(bytes) and privateMint(bytes) each first require their sale flag (both false at the block: 'Public mint is closed', 'Private mint is closed'). Each then hashes the caller, the contract and the chain id, recovers the address with the ecrecover precompile (OpenZeppelin-style tryRecover: staticcall forwarding all gas, half-order check on s) and requires it to equal the address in storage slot 0x11 (signerWallet). setSignerWallet(address) is onlyOwner (OZ v5 OwnableUnauthorizedAccount) and writes slot 0x11. Owner 0xb3f5.. is an EOA with 35 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path for a signer with code: selector 0x1626ba7e is absent, and the disassembly has one STATICCALL, the recovery.
- Ruled out: Direct path without a signature: owner-only airdropReserve and batchAirdropReserve mint the 77 reserve tokens (0 minted at the block); they do not replace the signed public or private mint.
- Ruled out: Key state: slot 0x11 and signerWallet() agree; the key has no code and nonce 0, so it is presumed live. Key holder not identified.
- Ruled out: Setter: a call from a non-owner reverts with OwnableUnauthorizedAccount; the same call from the owner succeeds at the block.
- Ruled out: Dormant: both mints are closed and 1 of 7777 tokens exists; the owner can reopen them (setPublicMintActive, setPrivateMintActive), so the path is not closed for good.
- Ruled out: Gas: GAS is forwarded to the recovery, no fixed amount; no replay in the dossier; no calls to this address in 90 days (dossier use); no copies.
- Ruled out: No rated EIP-8151 issue seen beside this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
