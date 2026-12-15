---
id: wrappeddai-30c72421-signed-shortcut-lost
format: 2
title: WrappedDAI holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still approve by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30c724216b890c034e0a1c299ae641565f85355e'
  name: WrappedDAI
  code: bytecode
  code_url: https://etherscan.io/address/0x30c724216b890c034e0a1c299ae641565f85355e#code
  proxy_of: '0xe5b3d654bce88a3097940efc7ffa5412e1e55f58'
  copies: 2
  family: 1957585018c2f2ea5cf2fc9bba01af3b
  upgradeable: 'yes'
  admin: '0x665e8e2b3fa47d56ceefd114f0b3904d04d05131'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to approve by direct call, not by permit.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x30c724216b890c034e0a1c299ae641565f85355e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xe5b3d654bce88a3097940efc7ffa5412e1e55f58'
  says: the proxy runs the code at 0xe5b3d654…
  for:
  - proxy_of
- id: impl-code
  code: '0xe5b3d654bce88a3097940efc7ffa5412e1e55f58'
  is: contract
  bytes: 11950
  says: the implementation is 11,950 bytes of contract code (hash 0xf2aa0296…, the code read)
  for:
  - notes
- id: admin-imm
  bytecode: '0x30c724216b890c034e0a1c299ae641565f85355e'
  has: 665e8e2b3fa47d56ceefd114f0b3904d04d05131
  says: the proxy's runtime code holds its ProxyAdmin as an immutable
  for:
  - notes
- id: pa-only
  source: '0x30c724216b890c034e0a1c299ae641565f85355e'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  lines:
  - 94
  - 96
  has: if (msg.sender == _proxyAdmin()) { if (msg.sig != ITransparentUpgradeableProxy.upgradeToAndCall.selector)
    {
  says: only the ProxyAdmin reaches upgradeToAndCall
  for:
  - notes
- id: pa-owner-fn
  source: '0x30c724216b890c034e0a1c299ae641565f85355e'
  file: '@openzeppelin/contracts/proxy/transparent/ProxyAdmin.sol'
  lines:
  - 38
  - 43
  has: 'bytes memory data ) public payable virtual onlyOwner { proxy.upgradeToAndCall{value: msg.value}(implementation,
    data);'
  says: only the ProxyAdmin's owner can upgrade the proxy
  for:
  - notes
- id: pa-owner
  call: '0x665e8e2b3fa47d56ceefd114f0b3904d04d05131'
  fn: owner()(address)
  is: '0x6af8e37364bed76be7d706e51d2a79fe3ddc2505'
  says: the ProxyAdmin's owner, who can upgrade the code, at the block
  for:
  - notes
- id: permit-sel
  selector: '0xe5b3d654bce88a3097940efc7ffa5412e1e55f58'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - notes
- id: ec
  bytecode: '0xe5b3d654bce88a3097940efc7ffa5412e1e55f58'
  has: 600060018888888860405160008152602001604052604051611e679493929190612e04565b6020604051602081039080840390855afa
  says: the code calls the ecrecover precompile at 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: owner-eq
  bytecode: '0xe5b3d654bce88a3097940efc7ffa5412e1e55f58'
  has: 8973ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610f5b57
  says: permit requires the recovered address to equal the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: inv-signer
  bytecode: '0xe5b3d654bce88a3097940efc7ffa5412e1e55f58'
  has: 7f4b800e46
  says: the code carries ERC2612InvalidSigner, permit's revert when they differ
  for:
  - evidence-1
  - what
- id: permit-write
  bytecode: '0xe5b3d654bce88a3097940efc7ffa5412e1e55f58'
  has: 5b610f668a8a8a61105d56
  says: after the check, permit calls the allowance write at 0x105d with owner, spender and value
  for:
  - evidence-1
  - evidence-2
- id: approve-path
  bytecode: '0xe5b3d654bce88a3097940efc7ffa5412e1e55f58'
  has: 5b60008061048e611055565b905061049b81858561105d56
  says: approve calls the same allowance write with the caller (0x1055, CALLER) as owner
  for:
  - evidence-2
  - justification
  - what
- id: approve-sel
  selector: '0xe5b3d654bce88a3097940efc7ffa5412e1e55f58'
  fn: approve(address,uint256)
  says: the code has approve, the direct path
  for:
  - what
- id: no-1271
  selector: '0xe5b3d654bce88a3097940efc7ffa5412e1e55f58'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code does not ask ERC-1271
  for:
  - action
  - what
- id: no-1271-legacy
  selector: '0xe5b3d654bce88a3097940efc7ffa5412e1e55f58'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code does not ask legacy ERC-1271
  for:
  - what
- id: no-pause
  selector: '0xe5b3d654bce88a3097940efc7ffa5412e1e55f58'
  fn: paused()
  absent: true
  says: the code has no pause flag
  for:
  - notes
- id: no-owner
  selector: '0xe5b3d654bce88a3097940efc7ffa5412e1e55f58'
  fn: owner()
  absent: true
  says: the code has no owner
  for:
  - notes
- id: approve-call
  call: '0x30c724216b890c034e0a1c299ae641565f85355e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000005678'
  - '1'
  from: '0x0000000000000000000000000000000000001234'
  is: true
  says: a direct approve by an account succeeds through the proxy
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x30c724216b890c034e0a1c299ae641565f85355e'
  fn: name()(string)
  is: WrappedDAI
  says: the token's name at the block
  for:
  - name
  - what
- id: supply
  call: '0x30c724216b890c034e0a1c299ae641565f85355e'
  fn: totalSupply()(uint256)
  is: '30855194107725631167415'
  says: the token's supply at the block is 30,855.19 tokens of 18 decimals
  for:
  - what
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x30c724216b890c034e0a1c299ae641565f85355e'
  is: '5'
  says: the proxy holds 5 wei of DAI, dust
  for:
  - notes
- id: delegation
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f999cabf3d720fcdb0a7214ca070b458d113e423/studies/eip-8151-impact/README.md#L26-L28
  says: the change still recovers an account that holds an EIP-7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-30c72421, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. WrappedDAI behind a TransparentUpgradeableProxy; the implementation is unverified, read from bytecode
    as an OpenZeppelin 5 ERC20Permit (candidate); proxy_of backed by the implementation slot. Refuter agreed; card
    check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OZ5 ERC20Permit bytecode: permit reverts ERC2612InvalidSigner unless ecrecover returns owner, approve direct; impl slot and supply read"
  claims: "9a8ccf6cf61c55f73af39caa29cf31a21aa776f6d2fffe62f482c1aa6545aed0"
related: []
---

## What happens

WrappedDAI sets an allowance by permit only when the ECDSA-recovered address is the owner named in the call; it has no ERC-1271 check. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps signing. Its supply is about 30,855 tokens.

## Evidence

- [The code it runs](https://etherscan.io/address/0xe5b3d654bce88a3097940efc7ffa5412e1e55f58#code) is unverified; permit recovers the signer with ecrecover and reverts unless it is the owner named in the call.
- [The code it runs](https://etherscan.io/address/0xe5b3d654bce88a3097940efc7ffa5412e1e55f58#code) sets the caller's own allowance in approve, through the same write as permit, with no signature.

## Reviewer notes

### Mechanism

0x30c7… is an OpenZeppelin v5 TransparentUpgradeableProxy; the EIP-1967 slot points at 0xe5b3d654… (11,950 bytes, unverified), an OpenZeppelin v5 upgradeable ERC-20 with EIP-2612 permit (ERC20 storage 0x52c63247…, Nonces, EIP712), plus deposit/withdraw/join/exit and a DAI-savings link (l1DSR, l1Token). permit (0xd505accf -> 0x0e2a) checks the deadline, hashes the Permit typehash 0x6e71edae… with the owner's nonce (0x0e6f-0x0eca), recovers the signer at 0x1e43-0x1e78 (PUSH1 1 … GAS STATICCALL: all gas, no constant), requires the result to equal the owner argument (EQ at 0x0f18) else reverts ERC2612InvalidSigner (0x4b800e46), then calls the allowance write 0x105d with (owner, spender, value). approve (0x095ea7b3 -> 0x0483) calls the same 0x105d with CALLER (0x1055) as owner. The code has one recovery only; the other STATICCALL (0x08fb) is a balanceOf. No ERC-1271 selector, no owner(), no paused(), no upgradeToAndCall: only the proxy's ProxyAdmin 0x665e8e… (owner 0x6af8e373… at the block) can change the code (TransparentUpgradeableProxy.sol 94-96; ProxyAdmin.sol 38-43, onlyOwner).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A stored signer (PQ-17): the recovered address is compared with the owner argument of the call (EQ at 0x0f18), not with a stored key; the code has no signer getter and no owner().
- Ruled out: An ERC-1271 path for a holder with real code: neither isValidSignature(bytes32,bytes) 0x1626ba7e nor isValidSignature(bytes,bytes) 0x20c13b0b is in the code.
- Ruled out: A fixed gas amount: the precompile call forwards GAS (0x1e77-0x1e78); the dossier lists no replay of this address.
- Ruled out: A signature another party holds and checks later: permit is checked in the same call that sets the allowance.
- Ruled out: A pause or owner gate on permit: the code has no paused() and no owner(); permit's guards are the deadline, the nonce and the signature.
- Ruled out: Other signed paths: the code has one ecrecover call; selector 0xc02a38b7 is a reinitializer(17) that only writes the OpenZeppelin Initializable slot (0x0cfc-0x0e29).
- Ruled out: A recovery in the proxy itself: its runtime code has no CALL or STATICCALL, only two DELEGATECALLs to the EIP-1967 implementation.
- Ruled out: The bundled ERC721V1 lead from the proxy's verified source: wrong; 0xe5b3 runs an ERC-20 with permit, not the NFT mint.
- Ruled out: Holdings: the proxy holds 5 wei of DAI and the tool reads no ETH; its supply (30,855 tokens) is backed elsewhere (deposit/withdraw and a DAI-savings link), which the card does not claim.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
