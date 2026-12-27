---
id: contract-0ca70b6e-rotate-signer-before-migrating
format: 2
title: The paymaster's signer keys must be rotated before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until a signer's account takes real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ca70b6e1617b156c4bf773f072bd2ec6111902b'
  code: bytecode
  code_url: https://etherscan.io/address/0x0ca70b6e1617b156c4bf773f072bd2ec6111902b#code
  proxy_of: '0xdf8be99abdb123c7643606ceb9131fb85c358cda'
  copies: 2
  family: 4b5173125c2101753a22844426eca183
  upgradeable: 'yes'
  admin: '0x610b463d2f57d2e0d9e785a7ff423fbae36f0624'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace each signer key with setSignerStatus before its account takes real code; an EIP-7702 delegation
  keeps verifying.
evidence_level: bytecode
checks:
- id: impl-code
  code: '0xdf8be99abdb123c7643606ceb9131fb85c358cda'
  is: contract
  bytes: 8372
  says: the code this proxy runs is a contract of 8,372 bytes
  for:
  - notes
- id: impl-slot
  storage: '0x0ca70b6e1617b156c4bf773f072bd2ec6111902b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000df8be99abdb123c7643606ceb9131fb85c358cda'
  says: this proxy delegates to that implementation at the block
  for:
  - notes
- id: owner
  call: '0x0ca70b6e1617b156c4bf773f072bd2ec6111902b'
  fn: owner()(address)
  is: '0x610b463d2f57d2e0d9e785a7ff423fbae36f0624'
  says: the account that can replace a signer in the list
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paymaster
  selector: '0xdf8be99abdb123c7643606ceb9131fb85c358cda'
  fn: validatePaymasterUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)()
  says: the code dispatches the ERC-4337 paymaster validation function for a user operation
  for:
  - evidence-1
  - what
- id: zero-guard
  call: '0x0ca70b6e1617b156c4bf773f072bd2ec6111902b'
  data: '0x8d0abcda00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  from: '0x610b463d2f57d2e0d9e785a7ff423fbae36f0624'
  reverts_with: '0xbf18af43'
  says: setSignerStatus refuses the zero address (InvalidSigner), so a failed recovery cannot match a signer
  for:
  - what
- id: ecrecover
  bytecode: '0xdf8be99abdb123c7643606ceb9131fb85c358cda'
  has: '0x60015afa'
  says: the runtime code calls the ecrecover precompile once (PUSH1 1, GAS, STATICCALL)
  for:
  - evidence-1
  - what
- id: signer-list
  bytecode: '0xdf8be99abdb123c7643606ceb9131fb85c358cda'
  has: '0x5f8181526003602052604090205460ff16'
  says: right after the recovery the code reads mapping slot 3 for the recovered address
  for:
  - evidence-1
  - what
- id: selector-set
  selector: '0xdf8be99abdb123c7643606ceb9131fb85c358cda'
  fn: setSignerStatus(address,bool)()
  says: the code dispatches a setSignerStatus(address,bool) function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-write
  bytecode: '0xdf8be99abdb123c7643606ceb9131fb85c358cda'
  has: '0x60207f89cf3183fbdd7fed09f147946384db4be03e9e35a4c862c059f1be7e9e287ab591838552600382526040852060ff1981541660ff8316179055'
  says: setSignerStatus writes mapping slot 3 and logs SignerStatusChanged(address,bool)
  for:
  - evidence-2
  - what
- id: guard
  call: '0x0ca70b6e1617b156c4bf773f072bd2ec6111902b'
  data: '0x8d0abcda000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0x118cdaa7'
  says: setSignerStatus refuses a caller that is not the owner (OwnableUnauthorizedAccount)
  for:
  - action
  - evidence-2
  - what
- id: rotate-ok
  call: '0x0ca70b6e1617b156c4bf773f072bd2ec6111902b'
  data: '0x8d0abcda000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x610b463d2f57d2e0d9e785a7ff423fbae36f0624'
  reverts: false
  says: the same call simulated from the owner passes, so the owner can add a signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: refused
  call: '0x0ca70b6e1617b156c4bf773f072bd2ec6111902b'
  data: '0x52b7512c0000000000000000000000000000000000000000000000000000000000000060222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000002600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c1111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000081bf3d366e8d2abf9a308272d9d3ce0fe99188ab6259fc42603e11f27101ba7369658babf2df662411cad1a3108c7d1ab2320280ae899e781dc3596e1901f2931c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004181bf3d366e8d2abf9a308272d9d3ce0fe99188ab6259fc42603e11f27101ba7369658babf2df662411cad1a3108c7d1ab2320280ae899e781dc3596e1901f2931c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x433709009b8330fda32311df1c2afa402ed8d009'
  is: '0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000022222222222222222222222222222222222222222222222222222222222222220000000000000000000000001111111111111111111111111111111111111111'
  says: a user operation signed by an address the signer list does not hold returns validationData 1
  for:
  - evidence-1
  - what
- id: accepted
  call: '0x0ca70b6e1617b156c4bf773f072bd2ec6111902b'
  data: '0x52b7512c0000000000000000000000000000000000000000000000000000000000000060222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000002600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c1111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000081bf3d366e8d2abf9a308272d9d3ce0fe99188ab6259fc42603e11f27101ba7369658babf2df662411cad1a3108c7d1ab2320280ae899e781dc3596e1901f2931c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004181bf3d366e8d2abf9a308272d9d3ce0fe99188ab6259fc42603e11f27101ba7369658babf2df662411cad1a3108c7d1ab2320280ae899e781dc3596e1901f2931c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x433709009b8330fda32311df1c2afa402ed8d009'
  override:
    '0x0ca70b6e1617b156c4bf773f072bd2ec6111902b':
      stateDiff:
        '0xa639ca38cd1d34100cfc76459abdd897a37a1e2496905a6084f16371df18a951': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000022222222222222222222222222222222222222222222222222222222222222220000000000000000000000001111111111111111111111111111111111111111'
  says: the same operation returns validationData 0 once its recovered signer is in the list, so the list decides
  for:
  - notes
- id: no-1271
  bytecode: '0xdf8be99abdb123c7643606ceb9131fb85c358cda'
  has: '0x1626ba7e'
  absent: true
  says: the runtime code has no ERC-1271 entry, so a signer contract is never asked
  for:
  - notes
- id: deposit
  call: '0x0ca70b6e1617b156c4bf773f072bd2ec6111902b'
  fn: getDeposit()(uint256)
  is: 0
  says: the paymaster has no deposit at its entry point at the block
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0ca70b6e1617b156c4bf773f072bd2ec6111902b'
  is: 0
  says: the paymaster holds no ETH at the block
  for:
  - evidence-3
  - what
- id: tx-upgrade
  tx: '0x9ca6d80851afb31ab19baf31035c8ebc7e8ffdcad5fb9f686fda5a6b0fc7536c'
  to: '0x0ca70b6e1617b156c4bf773f072bd2ec6111902b'
  ok: true
  says: the owner's upgradeToAndCall set this implementation at block 26,376,714
  for:
  - evidence-3
- id: entry-point
  call: '0x0ca70b6e1617b156c4bf773f072bd2ec6111902b'
  fn: entryPoint()(address)
  is: '0x433709009b8330fda32311df1c2afa402ed8d009'
  says: the entry point this paymaster serves at the block
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: setter-ok
  call: "0x0ca70b6e1617b156c4bf773f072bd2ec6111902b"
  data: "0x8d0abcda000000000000000000000000abababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x610b463d2f57d2e0d9e785a7ff423fbae36f0624"
  is: "0x"
  says: the owner replaces the signer by a direct call (setSignerStatus), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x0ca70b6e1617b156c4bf773f072bd2ec6111902b"
  data: "0x8d0abcda000000000000000000000000abababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call the contract reads the new signer"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0ca70b6e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The paymaster validates each user operation by ECDSA recovery and accepts it only when the recovered
    address has a non-zero status in its signer mapping (slot 3), which setSignerStatus rewrites for the owner alone
    (owner 0x610b463d..., no code, upgraded this proxy on 2026-11-09). INFORMATIONAL, PQ-17: nothing fails unless
    a signer''s account takes real code, and the owner can replace it first. Candidate: the implementation is unverified
    and the card rests on bytecode and calls. The signer list has a getter, so the card does not claim it has none;
    which keys it holds at the block is left open for the logs. Refuter agreed, rebuilding the refused/accepted
    pair and confirming the override slot.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The runtime code calls ecrecover and looks the recovered address up in its signer list; setSignerStatus is owner-only and writes that list, and the owner is 0x610b463d..., which sent the upgrade on 2026-11-09. The paymaster holds no ETH and no deposit. PQ-17 and INFORMATIONAL fit; the card is a candidate from unverified code."
  claims: "225b10e38080bbfbfa7899a36e8d3b919721d9f04a8b6d3a0ddadfa627b67e76"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers a stored signer-list member in the bundler's transaction, before the signer's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "106331bd8c912548ae31de7fd398810525446370d77ec03c64c6e522e2217360"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "815908ae348d15b7f507a4e07eae9e6362eb1ac298fd17cc08b342890c249774"
related: []
---

## What happens

This paymaster checks a user operation's signature by recovering the signer with ECDSA and looking it up in its signer list; its owner can replace a signer with a call. If a signer's account takes real code, what it signs is refused; no vouch can be set in the bundler's validation.

## Evidence

- [The paymaster's code](https://etherscan.io/address/0x0ca70b6e1617b156c4bf773f072bd2ec6111902b#code) calls ecrecover and reads the recovered address from its signer list; any other signer fails validation.
- [setSignerStatus](https://etherscan.io/address/0x0ca70b6e1617b156c4bf773f072bd2ec6111902b#code) is owner-only and writes that list; its owner is 0x610b463d2f57d2e0d9e785a7ff423fbae36f0624.
- [The owner's upgrade](https://etherscan.io/tx/0x9ca6d80851afb31ab19baf31035c8ebc7e8ffdcad5fb9f686fda5a6b0fc7536c) on 2026-11-09 set this implementation; the paymaster holds no ETH and no deposit.

## Reviewer notes

### Mechanism

The proxy is a 76-byte ERC-1967 forwarder; the code it runs, 0xdf8be9…, is unverified, so everything here is read from its runtime code and from calls at the block. validatePaymasterUserOp (0x52b7512c) builds a 480-byte struct hash over the user operation's fields, a slice of paymasterAndData, chainid, msg.sender and address(this), prefixes it with the eth-signed-message header and calls the ecrecover precompile once (pc 8114: PUSH1 1, GAS, STATICCALL), through the OpenZeppelin ECDSA tryRecover code (the secp256k1n/2 check and the four RecoverError codes are in the same block). The recovered address is masked and read as mapping slot 3, signerStatus[recovered]; the value decides the returned validationData. A later branch compares the recovered address with the address packed in slot 7. setSignerStatus(address,bool) (0x8d0abcda) runs the Ownable check first, writes signerStatus[signer] at slot 3 and logs SignerStatusChanged(address,bool) (topic 0x89cf3183…). A call with a signature from an address the list does not hold comes back with validationData 1; the same call with that address set in the list comes back 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: no ERC-1271 path: the runtime code holds neither 0x1626ba7e nor its shifted form, so a signer contract is never asked and only an ECDSA recovery counts (bytecode check).
- Ruled out: the signer list has no getter in the dispatcher, so the card does not name the keys; which keys it holds at the block is a question for the logs.
- Ruled out: slot 7 holds an address and the validation path compares it with the recovered address; a call carrying a signature from that address, with signerStatus set for it by a state override, still returned validationData 1, so slot 7 is not a second way in.
- Ruled out: an EIP-7702 delegation still recovers under EIP-8151; only an account that takes real code stops being recovered.
- Ruled out: the paymaster holds nothing at the block (no ETH, no entry-point deposit) and the only calls to it in 90 days are its owner's upgrade and two entry-point settings, so no user operation is at stake today.
- Ruled out: no replay is cited: the dossier lists no replay of a user operation for this code, and no user operation has called it.
- Covered: the owner 0x610b…0624 replaces the signer by setSignerStatus, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### Questions

- Which keys are in the signer list at the block, and is any set? The mapping has no getter and only the SignerStatusChanged logs show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.
