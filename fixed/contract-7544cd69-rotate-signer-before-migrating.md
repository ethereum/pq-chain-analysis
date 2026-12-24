---
id: contract-7544cd69-rotate-signer-before-migrating
format: 2
title: Smart account cannot run while its signer is a contract
status: candidate
severity: INFORMATIONAL
justification: "Dormant: its owner is a contract, which can't sign; a new owner key could bundle its own operations and vouch first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7544cd69aca213d9eb9fcb221ce15f36c6a877b3'
  code: bytecode
  code_url: https://etherscan.io/address/0x7544cd69aca213d9eb9fcb221ce15f36c6a877b3#code
  proxy_of: '0x8e351774b73248e98adc053bf30a5e7d5c2105c7'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use transferOwnership to set a new owner whose account has no real code, then rotate that key before it
  takes real code.
evidence_level: bytecode
checks:
- id: owner
  call: '0x7544cd69aca213d9eb9fcb221ce15f36c6a877b3'
  fn: owner()(address)
  is: '0x85d36c9b97864f72dcD0f69D73D644Bd3384bE84'
  says: the account's stored owner is 0x85d36c9b
  for:
  - evidence-1
  - justification
  - what
- id: ocode
  code: '0x85d36c9b97864f72dcd0f69d73d644bd3384be84'
  is: contract
  bytes: 61
  says: the owner is a contract with 61 bytes of code
  for:
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x8e351774b73248e98adc053bf30a5e7d5c2105c7'
  has: 039060015afa
  says: the code recovers signatures with the ecrecover precompile on all gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: oslot
  bytecode: '0x8e351774b73248e98adc053bf30a5e7d5c2105c7'
  has: e199048347f9c89f7cd4f856dc3bcc386cb5ce9df2c034c6991af445d2a7260f
  says: the code reads the owner from its own storage slot
  for:
  - evidence-1
- id: vuo
  selector: '0x8e351774b73248e98adc053bf30a5e7d5c2105c7'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the account validates EntryPoint user operations
  for:
  - what
- id: vuo-bad
  call: '0x7544cd69aca213d9eb9fcb221ce15f36c6a877b3'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000007544cd69aca213d9eb9fcb221ce15f36c6a877b3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a user operation signed by another key fails validation
  for:
  - evidence-2
- id: vuo-good
  call: '0x7544cd69aca213d9eb9fcb221ce15f36c6a877b3'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000007544cd69aca213d9eb9fcb221ce15f36c6a877b3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x7544cd69aca213d9eb9fcb221ce15f36c6a877b3':
      stateDiff:
        '0xe199048347f9c89f7cd4f856dc3bcc386cb5ce9df2c034c6991af445d2a7260f': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: the same signature passes once the owner slot holds its address
  for:
  - notes
- id: isig
  call: '0x7544cd69aca213d9eb9fcb221ce15f36c6a877b3'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: a valid signature from another key gets the ERC-1271 failure value
  for:
  - evidence-2
- id: nonce
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x7544cd69aca213d9eb9fcb221ce15f36c6a877b3'
  - 0
  is: 0
  says: the EntryPoint's nonce for the account is zero
  for:
  - evidence-2
- id: xfer
  call: '0x7544cd69aca213d9eb9fcb221ce15f36c6a877b3'
  data: '0xf2fde38b0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x85d36c9b97864f72dcd0f69d73d644bd3384be84'
  is: 0x
  says: the owner can set a new owner
  for:
  - action
  - evidence-3
  - justification
  - what
- id: xfer-self
  call: '0x7544cd69aca213d9eb9fcb221ce15f36c6a877b3'
  data: '0xf2fde38b0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x7544cd69aca213d9eb9fcb221ce15f36c6a877b3'
  is: 0x
  says: the account itself can set a new owner
  for:
  - evidence-3
  - what
- id: xfer-other
  call: '0x7544cd69aca213d9eb9fcb221ce15f36c6a877b3'
  data: '0xf2fde38b0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x8e4a23d6000000000000000000000000000000000000000000000000000000000000dead'
  says: another caller is refused with Unauthorized
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7544cd69aca213d9eb9fcb221ce15f36c6a877b3'
  is: 109773511813211
  says: the account holds 0.000109773511813211 ETH
  for:
  - notes
- id: impl-slot
  storage: '0x7544cd69aca213d9eb9fcb221ce15f36c6a877b3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008e351774b73248e98adc053bf30a5e7d5c2105c7'
  says: the proxy's implementation slot points at 0x8e351774
  for:
  - notes
- id: admin-slot
  storage: '0x7544cd69aca213d9eb9fcb221ce15f36c6a877b3'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is empty
  for:
  - upgradeable
- id: no-upgrade
  bytecode: '0x8e351774b73248e98adc053bf30a5e7d5c2105c7'
  has: 3659cfe6
  absent: true
  says: the implementation holds no upgradeTo selector
  for:
  - upgradeable
- id: no-upgrade2
  bytecode: '0x8e351774b73248e98adc053bf30a5e7d5c2105c7'
  has: 4f1ef286
  absent: true
  says: the implementation holds no upgradeToAndCall selector
  for:
  - upgradeable
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0x7544cd69aca213d9eb9fcb221ce15f36c6a877b3'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: "the account trusts EntryPoint v0.7"
  for: [what]
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7544cd69, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy 0x7544cd69 runs the account logic at 0x8e351774 (EIP-1967 slot read at the block), one
    of four proxies of that code; the implementation''s own row was removed as never set up. The account validates
    with ecrecover against its owner slot and has no ERC-1271 path, and its owner is 0x85d36c9b, a 61-byte contract,
    so no key can sign for it and the account is dormant (EntryPoint nonce 0) rather than closed: transferOwnership
    writes that slot and can be reached from the owner, itself a smart account driven from EOA 0xe97bedd9. PQ-17
    migration notice, INFORMATIONAL rather than the study''s LOW: the account can take a new owner before any signature
    is needed. The code is unverified, so the card stays a candidate at bytecode evidence. The refuter re-read the
    recovery, the owner chain and the selectors and agreed with no objection, noting only that the card''s own transfer
    check does not by itself show the owner can act, which its owner-chain check supplies. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: operations recover the owner's signature against the owner slot with no ERC-1271 path, the owner is a contract so the account is dormant, and transferOwnership can set a new owner through the owner chain."
  claims: "11aa4c94324b862bfab8944f9046d1fdfdba8933487d879befcdc923194e49aa"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the stored owner is a contract with code whose code as deployed never writes the vouch, so the recovery still returns nothing; unfixed no-vouch holds, and the other finding is a copy."
  claims: "69a871a84ad868d139d9132cf3a8f1015d22d69c28f2eb871f6829c392f0a812"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "c77be159648d9e94d5706fe96916cd134c66e7d6ebec6ffc8223fbabcb7bd1bf"
related: []
---

## What happens

Operations run only for a signature that recovers to the owner. That owner is a contract, which can't sign, so the account is dormant until the owner sets a new one with transferOwnership. A new key that later takes real code can send its own operation to EntryPoint v0.7 and vouch first.

## Evidence

- [The account](https://etherscan.io/address/0x7544cd69aca213d9eb9fcb221ce15f36c6a877b3#code) recovers each signature with ecrecover and compares it with the owner stored in it; that owner, [0x85d36c9b](https://etherscan.io/address/0x85d36c9b97864f72dcD0f69D73D644Bd3384bE84), is a contract with 61 bytes of code.
- A valid signature from another key is refused by the account's signature check and its user-operation validation, and [the EntryPoint](https://etherscan.io/address/0x0000000071727De22E5E9d8BAf0edAc6f37da032) records no nonce for it.
- [transferOwnership](https://etherscan.io/address/0x7544cd69aca213d9eb9fcb221ce15f36c6a877b3#code) succeeds from the owner and from the account itself and reverts Unauthorized for another caller, so the owner can set a new signer without a signature.

## Reviewer notes

### Mechanism

ERC-1967 proxy 0x7544cd69aca213d9eb9fcb221ce15f36c6a877b3 over unverified 0x8e351774b73248e98adc053bf30a5e7d5c2105c7 (7,209 bytes; read from its disassembly and the dossier's decompiled code). validateUserOp (0x19822f7c) requires msg.sender == EntryPoint v0.7 (0x0000000071727De22E5E9d8BAf0edAc6f37da032), decodes userOp.signature and returns 0 only when ecrecover(hash, sig) equals the address in slot 0xe199048347f9c89f7cd4f856dc3bcc386cb5ce9df2c034c6991af445d2a7260f; the same check at 0x0304/0x16d5 also tries the personal-sign hash, and any other result returns 1. isValidSignature (0x1626ba7e) uses that check and returns 0xffffffff on failure. execute (0xb61d27f6) and cctpBurnToVerifyingAccount are EntryPoint-only. transferOwnership (0xf2fde38b) writes the owner slot and accepts msg.sender == owner() or address(this); anyone else gets Unauthorized(address) 0x8e4a23d6. The guard slot 0xe199...2610 and the CCIP router slot 0xe199...2612 are zero, so no guard hook runs and the CCIP path is closed. At the block owner() is 0x85d36c9b97864f72dcD0f69D73D644Bd3384bE84, a 61-byte EIP-1967 proxy whose EIP-712 domain names it a splits smart vault; its owner is 0x720fb0c2, another such proxy owned by the EOA 0xe97bedd9, and a simulated executeBatch chain from that EOA through both proxies to transferOwnership succeeds while a random sender gets 0x82b42900. EntryPoint.getNonce(account, 0) is 0; the account holds 0.000109773511813211 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code holds 0x1626ba7e only as its own dispatcher entry, so a contract owner is never asked for a signature.
- Ruled out: a direct execution path for the owner: execute from 0x85d36c9b97864f72dcD0f69D73D644Bd3384bE84 reverts Unauthorized(0x85d36c9b97864f72dcD0f69D73D644Bd3384bE84), and execute and the CCTP burn accept only the EntryPoint.
- Ruled out: the guard and the CCIP router: both slots are zero, so no guard hook runs and no CCIP message can be delivered.
- Ruled out: the copies: 0xa7cd3cb8 and 0xf468f4b9 have EOA owners (0x39ace7e3) and their own rows, and 0x0ae97364 has a Safe owner and no row; this card states this address's own state.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
