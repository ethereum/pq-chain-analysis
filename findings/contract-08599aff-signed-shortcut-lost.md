---
id: contract-08599aff-signed-shortcut-lost
format: 2
title: Token owners lose their signed transfer once their account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'Nothing locks: an owner whose account takes real code loses the signed transfer but keeps a direct
  one.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x08599aff0bb5611aa9deac8d02779f9decdc2904'
  code: bytecode
  code_url: https://etherscan.io/address/0x08599aff0bb5611aa9deac8d02779f9decdc2904#code
  proxy_of: '0xfd4d79ee32348f6f14804c6492d6184e20ffdea6'
  copies: 2
  family: 12adc5a97276591f092d6ea562050ff7
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Tell holders to move tokens with transferFrom before their account takes real code; the signed transfer
  stops after that.
evidence_level: bytecode
checks:
- id: shell
  code: '0x08599aff0bb5611aa9deac8d02779f9decdc2904'
  is: contract
  bytes: 804
  says: the address runs an 804-byte proxy contract, not a delegation
  for:
  - evidence-2
- id: impl
  storage: '0x08599aff0bb5611aa9deac8d02779f9decdc2904'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xfd4d79ee32348f6f14804c6492d6184e20ffdea6'
  says: the EIP-1967 implementation slot names the code that runs
  for:
  - evidence-1
  - evidence-2
- id: title
  call: '0x08599aff0bb5611aa9deac8d02779f9decdc2904'
  fn: name()(string)
  is: 'SEED 1: Postcards from Starry Night'
  says: the collection's own title, read through the proxy
  for:
  - notes
- id: transferfrom
  selector: '0xfd4d79ee32348f6f14804c6492d6184e20ffdea6'
  fn: transferFrom(address,address,uint256)
  says: the code has a direct transfer function
  for:
  - notes
- id: no1271
  selector: '0xfd4d79ee32348f6f14804c6492d6184e20ffdea6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check, so an owner with code is never asked
  for:
  - what
- id: direct
  call: '0x08599aff0bb5611aa9deac8d02779f9decdc2904'
  fn: transferFrom(address,address,uint256)()
  args:
  - '0x275751d4999FcbDb39A972C1c06b01b6FFDb9A45'
  - '0x1111111111111111111111111111111111111111'
  - 1
  from: '0x275751d4999FcbDb39A972C1c06b01b6FFDb9A45'
  is: 0x
  says: the owner of token 1 moves it by a direct transfer from its own account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stranger
  call: '0x08599aff0bb5611aa9deac8d02779f9decdc2904'
  fn: transferFrom(address,address,uint256)()
  args:
  - '0x275751d4999FcbDb39A972C1c06b01b6FFDb9A45'
  - '0x1111111111111111111111111111111111111111'
  - 1
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'ERC721A: transfer caller is not owner nor approved'
  says: a stranger's direct transfer is refused, so the owner's own call is what moves it
  for:
  - notes
- id: permit-ok
  call: '0x08599aff0bb5611aa9deac8d02779f9decdc2904'
  fn: transferByPermit(address,uint256,uint256,bytes)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 1795055879
  - '0x5a2e0a7e9dea0958e3d813207a15dc7085f1c71e0d8578758dff7dd6cc00667d482311e47f4e4987f72e3824558df0e7adacbda985a88c3eb274412241ff854f1c'
  from: '0x2222222222222222222222222222222222222222'
  is: 0x
  override:
    '0x08599aff0bb5611aa9deac8d02779f9decdc2904':
      stateDiff:
        '0x457c8a48b4735f56b938837eb0a8a5f9c55f23c1a85767ce3b65c3e59d3d32b7': '0x00000002000000006582bb4ff39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: the permit moves token 1 when its ownership record holds the signing key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x08599aff0bb5611aa9deac8d02779f9decdc2904'
  fn: transferByPermit(address,uint256,uint256,bytes)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 1795055879
  - '0x5a2e0a7e9dea0958e3d813207a15dc7085f1c71e0d8578758dff7dd6cc00667d482311e47f4e4987f72e3824558df0e7adacbda985a88c3eb274412241ff854f1c'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'ERC721A: INVALID_SIGNATURE'
  says: the same signature is refused while the token's owner record is unchanged
  for:
  - evidence-1
  - justification
  - what
- id: permit-sender
  call: '0x08599aff0bb5611aa9deac8d02779f9decdc2904'
  fn: transferByPermit(address,uint256,uint256,bytes)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 1795055879
  - '0x5a2e0a7e9dea0958e3d813207a15dc7085f1c71e0d8578758dff7dd6cc00667d482311e47f4e4987f72e3824558df0e7adacbda985a88c3eb274412241ff854f1c'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: 'ERC721A: INVALID_SIGNATURE'
  says: 'the signer''s own address as caller does not make it pass: the token''s owner is compared'
  for:
  - notes
- id: manager
  call: '0x08599aff0bb5611aa9deac8d02779f9decdc2904'
  fn: manager()(address)
  is: '0x7b58fb56ca695d91f23623b090eac2f7f21c08f9'
  says: the manager is a different address from the permit signer
  for:
  - notes
- id: admin0
  storage: '0x08599aff0bb5611aa9deac8d02779f9decdc2904'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: nouups
  selector: '0xfd4d79ee32348f6f14804c6492d6184e20ffdea6'
  fn: upgradeTo(address)
  absent: true
  says: the implementation's dispatch has no upgrade function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-08599aff, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The collection''s transferByPermit (selector 0x3ce1fffd) rebuilds an EIP-712 digest and requires
    the recovered address to equal the token''s current owner, read from the packed ownership record at keccak256(tokenId,
    0xfe); the code has no ERC-1271 path, and setManager only writes the manager at slot 0x12c, which gates minting
    and the approval hook. The row''s stored-signer claim (PQ-17) is therefore wrong: the signer is the token''s
    own owner, and the owner can also move the token by transferFrom, which makes this PQ-19 signed-shortcut-lost,
    INFORMATIONAL, impact liveness. The decisive evidence is a state-override pair: the permit passes only when
    the ownership record holds the signing key and reverts ''ERC721A: INVALID_SIGNATURE'' otherwise, even from the
    signer''s own address. The implementation 0xfd4d79ee is unverified (14,563 bytes), so the card is bytecode evidence
    and stays a candidate. No transferByPermit call exists in the proxy''s 144 explorer transactions; that reading
    is in the Reviewer notes, not the card. The refuter agreed with no objection and the reader made no correction.'
- who: "reader-82"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the state-override pair settles it: the permit passes only with token 1's ownership record set to the signing key and reverts INVALID_SIGNATURE without it, and transferFrom is the owner's direct path"
  claims: "0e293e9ea757b1cb6ff7ae71c817295ca5a8d0e23e6bdf9d23a9aae855ed8716"
related: []
---

## What happens

A token of this collection moves when its owner signs with ECDSA through transferByPermit, and when the owner calls transferFrom itself. An owner whose account takes real code loses the signed transfer; an EIP-7702 delegation keeps working, and the direct call still moves the token.

## Evidence

- [The collection's code](https://etherscan.io/address/0xfd4d79ee32348f6f14804c6492d6184e20ffdea6#code) is unverified: the permit passes when the ownership record holds the signer, and fails otherwise.
- [The proxy](https://etherscan.io/address/0x08599aff0bb5611aa9deac8d02779f9decdc2904) runs that code; the owner of token 1 moves that token with a plain transferFrom from its own account.

## Reviewer notes

### Mechanism

Through the proxy, transferByPermit(to, tokenId, deadline, signature) rebuilds an EIP-712 digest: keccak256(0x1901, the domain separator in slot 0x12f, keccak256(PERMIT_TYPEHASH, to, tokenId, nonces[tokenId], deadline)), recovers the signer with ecrecover and requires it to equal the token's current owner, read from the packed ownership record at keccak256(tokenId, 0xfe). It then moves the token, increments the nonce and emits TransferByPermit; a deadline before the block reverts 'ERC721P: EXPIRED'. transferFrom and safeTransferFrom move the same token when the caller is its owner or an approved address. The decompiler reads setManager as owner-only, writing the manager at slot 0x12c, which gates minting and the transfer-approval hook; the permit's signer is the owner, not the manager. No ERC-1271 selector is in the code. The permit check's signature is over a fixed digest signed by the public test key 0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266, so it can be rebuilt from the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the row's old claim, a stored signer key that setManager replaces: with token 1's ownership record set to the signing key the permit passes, and with the real owner in place it reverts INVALID_SIGNATURE even when the signer is the caller (permit-ok, permit-bad, permit-sender); the manager is another address (manager).
- Ruled out: a comparison with msg.sender: the call from the signer's own address, without the override, still reverts (permit-sender).
- Ruled out: an ERC-1271 route for an owner with real code: neither selector is in the code (no1271).
- Ruled out: a direct path open to anyone: a stranger's transferFrom reverts 'transfer caller is not owner nor approved' (stranger), so the owner's own call is what moves the token.
- Ruled out: a standard upgrade path: the EIP-1967 admin slot is empty and the implementation's dispatch has no upgradeTo (admin0, nouups).
- Ruled out: use at the block: the explorer lists 144 transactions to this proxy and none calls transferByPermit, a reading of that list rather than a check; 33 of them are transfers, so the direct path is the one in use.
- Ruled out: a fault usable today: the signed call needs the owner's key and moves the owner's own token, so nothing of another holder's is at risk.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
