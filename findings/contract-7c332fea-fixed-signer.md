---
id: contract-7c332fea-fixed-signer
format: 2
title: Relay signer cannot be replaced; its key holder must avoid real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, callers lose the relayed call and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c332fea58056d1ef6ab2b2016ce4900773dc399'
  code: bytecode
  code_url: https://etherscan.io/address/0x7c332fea58056d1ef6ab2b2016ce4900773dc399#code
  copies: 2
  family: '6110150a3c71317c356f527fd4dd4af0'
  admin: '0x8ace03fc45139fddba944c6a4082b604041d19fc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: 'Keep account 0x6beaaac7c5c094fd2a6e9f498bd8431b22b548d5 free of real code, as its key holder: nobody can
  replace this signer.'
evidence_level: executed
checks:
- id: signer
  storage: '0x7c332fea58056d1ef6ab2b2016ce4900773dc399'
  slot: '0x000000000000000000000000000000000000000000000000000000000000006d'
  is: '0x0000000000000000000000006beaaac7c5c094fd2a6e9f498bd8431b22b548d5'
  says: storage slot 0x6d holds 0x6beaaac7c5c094fd2a6e9f498bd8431b22b548d5
  for:
  - action
  - what
- id: sigcode
  code: '0x6beaaac7c5c094fd2a6e9f498bd8431b22b548d5'
  is: empty
  says: 0x6beaaac7c5c094fd2a6e9f498bd8431b22b548d5 has no code
  for:
  - action
- id: reject
  call: '0x7c332fea58056d1ef6ab2b2016ce4900773dc399'
  fn: acceptRelayedCall(address,address,bytes,uint256,uint256,uint256,uint256,bytes,uint256)(uint256,bytes)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '0x000000000000000000000000000000000000cafE'
  - 0x
  - '10'
  - '1000000000'
  - '500000'
  - '0'
  - '0xd6cbffa5cdf3f3fa12e63280756126a993547cdaf8bc7fcd284b8fa174cdb353284d52128324f002fe8688aeb2b3b6113f4424ac17af196559a586e7bab4de081c'
  - '0'
  from: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  is:
  - '11'
  - 0x
  says: acceptRelayedCall returns 11 (rejected) for an approval signed by a test key
  for:
  - evidence-1
  - justification
  - what
- id: accept
  call: '0x7c332fea58056d1ef6ab2b2016ce4900773dc399'
  fn: acceptRelayedCall(address,address,bytes,uint256,uint256,uint256,uint256,bytes,uint256)(uint256,bytes)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '0x000000000000000000000000000000000000cafE'
  - 0x
  - '10'
  - '1000000000'
  - '500000'
  - '0'
  - '0xd6cbffa5cdf3f3fa12e63280756126a993547cdaf8bc7fcd284b8fa174cdb353284d52128324f002fe8688aeb2b3b6113f4424ac17af196559a586e7bab4de081c'
  - '0'
  from: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  override:
    '0x7c332fea58056d1ef6ab2b2016ce4900773dc399':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000006d': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is:
  - '0'
  - 0x
  says: with slot 0x6d set to the test key's address, acceptRelayedCall returns 0 (accepted) for the same approval
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  call: '0x7c332fea58056d1ef6ab2b2016ce4900773dc399'
  fn: acceptRelayedCall(address,address,bytes,uint256,uint256,uint256,uint256,bytes,uint256)(uint256,bytes)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '0x000000000000000000000000000000000000cafE'
  - 0x
  - '10'
  - '1000000000'
  - '500000'
  - '0'
  - '0xd6cbffa5cdf3f3fa12e63280756126a993547cdaf8bc7fcd284b8fa174cdb353284d52128324f002fe8688aeb2b3b6113f4424ac17af196559a586e7bab4de081c'
  - '0'
  from: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  override:
    '0x7c332fea58056d1ef6ab2b2016ce4900773dc399':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000006d': '0x0000000000000000000000000000000000000000000000000000000000005555'
    '0x0000000000000000000000000000000000005555':
      code: '0x7f1626ba7e000000000000000000000000000000000000000000000000000000005f5260205ff3'
  is:
  - '11'
  - 0x
  says: with slot 0x6d set to a stub that answers the ERC-1271 magic value, acceptRelayedCall returns 11 (rejected)
  for:
  - evidence-1
  - what
- id: sel1271
  selector: '0x7c332fea58056d1ef6ab2b2016ce4900773dc399'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no isValidSignature(bytes32,bytes) selector
  for:
  - what
- id: sel1271b
  bytecode: '0x7c332fea58056d1ef6ab2b2016ce4900773dc399'
  has: 20c13b0b
  absent: true
  says: the code holds no bytes 20c13b0b, the legacy isValidSignature selector
  for:
  - what
- id: owner
  call: '0x7c332fea58056d1ef6ab2b2016ce4900773dc399'
  fn: owner()(address)
  is: '0x8ace03fc45139fddba944c6a4082b604041d19fc'
  says: owner() returns 0x8ace03fc45139fddba944c6a4082b604041d19fc
  for:
  - evidence-2
  - what
- id: ownerset
  call: '0x7c332fea58056d1ef6ab2b2016ce4900773dc399'
  fn: setGsnTrustedSigner(address)()
  args:
  - '0x000000000000000000000000000000000000bEEF'
  from: '0x8ace03fc45139fddba944c6a4082b604041d19fc'
  is: ''
  says: setGsnTrustedSigner succeeds when 0x8ace03fc45139fddba944c6a4082b604041d19fc calls it
  for:
  - what
- id: ownerrev
  call: '0x7c332fea58056d1ef6ab2b2016ce4900773dc399'
  fn: setGsnTrustedSigner(address)()
  args:
  - '0x000000000000000000000000000000000000bEEF'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: 'setGsnTrustedSigner reverts with ''Ownable: caller is not the owner'' for another caller'
  for:
  - what
- id: tladmin
  call: '0x8ace03fc45139fddba944c6a4082b604041d19fc'
  fn: admin()(address)
  is: '0x6f6580285a63f1e886548458f427f8695ba1a563'
  says: the timelock's admin() returns 0x6f6580285a63f1e886548458f427f8695ba1a563
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tlpending
  call: '0x8ace03fc45139fddba944c6a4082b604041d19fc'
  fn: pendingAdmin()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the timelock's pendingAdmin() returns the zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tlqueue
  call: '0x8ace03fc45139fddba944c6a4082b604041d19fc'
  fn: queueTransaction(address,uint256,string,bytes,uint256)(bytes32)
  args:
  - '0x7c332fea58056d1ef6ab2b2016ce4900773dc399'
  - '0'
  - setGsnTrustedSigner(address)
  - '0x000000000000000000000000000000000000000000000000000000000000beef'
  - '99999999999'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Call must come from admin
  says: queueTransaction reverts with 'Call must come from admin' for a caller other than the admin
  for:
  - action
  - evidence-2
  - what
- id: tlsetpending
  call: '0x8ace03fc45139fddba944c6a4082b604041d19fc'
  fn: setPendingAdmin(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Call must come from Timelock
  says: setPendingAdmin reverts with 'Call must come from Timelock' for an outside caller
  for:
  - what
- id: gcode
  code: '0x6f6580285a63f1e886548458f427f8695ba1a563'
  is: contract
  bytes: 419
  says: 0x6f6580285a63f1e886548458f427f8695ba1a563 holds 419 bytes of code
  for:
  - evidence-2
  - justification
  - what
- id: gaccept
  bytecode: '0x6f6580285a63f1e886548458f427f8695ba1a563'
  has: 630e18b681
  says: the code of 0x6f6580285a63f1e886548458f427f8695ba1a563 pushes the acceptAdmin() selector 0x0e18b681
  for:
  - action
  - evidence-2
  - justification
  - what
- id: hubbal
  call: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7c332fea58056d1ef6ab2b2016ce4900773dc399'
  is: '0'
  says: the RelayHub's balanceOf for this address returns 0
  for:
  - what
- id: hubdep
  selector: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  fn: depositFor(address)
  says: the RelayHub's code holds the depositFor(address) selector
  for:
  - notes
- id: hubaddr
  call: '0x7c332fea58056d1ef6ab2b2016ce4900773dc399'
  fn: getHubAddr()(address)
  is: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  says: getHubAddr() returns 0xd216153c06e857cd7f72665e0af1d7d82172f494
  for:
  - what
- id: "who-sends"
  call: "0x7c332fea58056d1ef6ab2b2016ce4900773dc399"
  fn: "acceptRelayedCall(address,address,bytes,uint256,uint256,uint256,uint256,bytes,uint256)(uint256,bytes)"
  args: ["0x000000000000000000000000000000000000bEEF", "0x000000000000000000000000000000000000cafE", "0x", "10", "1000000000", "500000", "0", "0xd6cbffa5cdf3f3fa12e63280756126a993547cdaf8bc7fcd284b8fa174cdb353284d52128324f002fe8688aeb2b3b6113f4424ac17af196559a586e7bab4de081c", "0"]
  from: "0xd216153c06e857cd7f72665e0af1d7d82172f494"
  is: ["11", "0x"]
  says: "the relay hub brings a caller's approval, and one the key did not sign is refused"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7c332fea, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to fixed-signer (PQ-17), INFORMATIONAL: relayed calls need one stored GSN signer; the owner
    Timelock''s admin can only acceptAdmin, so nobody can rotate it. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "62c6dc7f0c87281de9af7aa2546c32ae2bd1434482d84a9386c4f29dcbbe6637"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stored relay signer; the owner timelock's admin cannot queue (checked), so nobody replaces it. A relayed call is refused atomically and the RelayHub deposit is 0."
  claims: "27aa350720072d703eb3aec16471ddfc5af1291a71a5e5619c3b3e409e2af3d0"
related: []
---

## What happens

A relayed call is accepted only when one stored key signs it with ECDSA. If that account takes real code, relayed calls stop and callers can't make it vouch. Its owner is a timelock whose admin can't act, so nobody replaces the key. It is dormant, and its relay deposit is empty.

## Evidence

- [acceptRelayedCall](https://etherscan.io/address/0x7c332fea58056d1ef6ab2b2016ce4900773dc399#code) accepts a test key's approval only once that key is the stored signer.
- [The owner timelock](https://etherscan.io/address/0x8ace03fc45139fddba944c6a4082b604041d19fc#code) queues only for its admin, 0x6f6580285a63f1e886548458f427f8695ba1a563, which can only accept the role.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly (code hash 0x5f0b68bf...bb3c, as in the dossier). acceptRelayedCall (selector 0x83947ea0) hashes abi.encodePacked(relay, from, encodedFunction, fee, gasPrice, gasLimit, nonce, RelayHub 0xd216153c06e857cd7f72665e0af1d7d82172f494, this address), recovers approvalData with ECDSA (the precompile gets all gas) and compares the result with storage slot 0x6d; a mismatch returns 11 (rejected). setGsnTrustedSigner (0x4434ac3d) writes slot 0x6d behind an owner check (slot 0x33). The owner is Compound-style Timelock 0x8ace03fc45139fddba944c6a4082b604041d19fc, delay 172,800 s. Its admin is 0x6f6580285a63f1e886548458f427f8695ba1a563, 419 bytes with one CALL, to a constant target with the constant selector acceptAdmin(); its other two functions return constants (the Rari and Fei DAO timelock addresses). pendingAdmin is zero, setPendingAdmin needs the timelock itself, and the timelock queues only for its admin, so nothing can call setGsnTrustedSigner or transferOwnership. The code is not a proxy; its six DELEGATECALLs go to constant library addresses. One key sits on the only signed path: one ecrecover in the code, one stored signer. Amended text: callers need the key's signature and lose the relayed call when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code, and a stub answering the ERC-1271 magic value placed as the signer is refused.
- Ruled out: a junk-signature pass: the signer is set (slot 0x6d is non-zero) and a test key's signature is refused at the block.
- Ruled out: rotation today: setGsnTrustedSigner reverts for any caller but the timelock, and the timelock's admin cannot queue; so the row's old issue (rotate before migrating) does not hold and this is filed as a signer nobody can replace.
- Ruled out: a contract relying on an isValidSignature answer from here: the code has no isValidSignature function.
- Ruled out: the other address of this code family per the study, 0x4a785fa6fcd2e0845a24847beb7bddd26f996d4d: not read here; it is its own row if in use.
- Ruled out: a path closed for good: the deposit this address keeps at RelayHub 0xd216153c06e857cd7f72665e0af1d7d82172f494 is 0, so relays are unpaid today, but the hub has depositFor(address), which in GSN v1 anyone may call; the stored key has sent no transaction and is presumed live, so the path can reopen.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
