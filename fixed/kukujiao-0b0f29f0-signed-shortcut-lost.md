---
id: kukujiao-0b0f29f0-signed-shortcut-lost
format: 2
title: KuKuJiao's permit stops working for an account that takes real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost, and only by taking real code; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b0f29f0325227e3b2868d789239194b1a5c36fc'
  name: KuKuJiao
  code: verified
  code_url: https://etherscan.io/address/0x0b0f29f0325227e3b2868d789239194b1a5c36fc#code
  copies: 3
  family: 3dd02746fb726f4cd91b3bb473c02e00
  upgradeable: 'no'
  admin: '0x91cf0f28c649fd84af9a1c5a56e55399f40574a9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Warn holders that permit stops working once their account takes real code; they should approve directly.
evidence_level: bytecode
checks:
- id: name
  call: '0x0b0f29f0325227e3b2868d789239194b1a5c36fc'
  fn: name()(string)
  is: KuKuJiao
  says: the token answers KuKuJiao to name()
  for:
  - name
  - what
- id: supply
  call: '0x0b0f29f0325227e3b2868d789239194b1a5c36fc'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000000'
  says: totalSupply() answers the whole supply, in base units
  for:
  - evidence-2
  - what
- id: holder
  call: '0x0b0f29f0325227e3b2868d789239194b1a5c36fc'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8d4aaef3a0190195d03598fe23cf87f22e860bba'
  is: '100000000000000000000000000000'
  says: that one address holds a balance equal to totalSupply()
  for:
  - evidence-2
  - what
- id: holder-code
  code: '0x8d4aaef3a0190195d03598fe23cf87f22e860bba'
  is: contract
  bytes: 171
  says: the holder is a contract with 171 bytes of code
  for:
  - evidence-2
  - what
- id: holder-version
  call: '0x8d4aaef3a0190195d03598fe23cf87f22e860bba'
  fn: VERSION()(string)
  is: 1.4.1
  says: the holder's proxy answers VERSION() 1.4.1, the Safe proxy that delegates to its masterCopy
  for:
  - notes
- id: transfer-sel
  selector: '0x0b0f29f0325227e3b2868d789239194b1a5c36fc'
  fn: transfer(address,uint256)
  says: the code has the ERC-20 transfer function
  for:
  - what
- id: approve-sel
  selector: '0x0b0f29f0325227e3b2868d789239194b1a5c36fc'
  fn: approve(address,uint256)
  says: the code has the ERC-20 approve function
  for:
  - evidence-1
  - what
- id: permit-sel
  selector: '0x0b0f29f0325227e3b2868d789239194b1a5c36fc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - action
  - evidence-1
  - what
- id: permit-ok
  call: '0x0b0f29f0325227e3b2868d789239194b1a5c36fc'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b93b9acf83520c1941ec22e3057c70c5715eeccc70e2f8c0dad78fad63d5d292a364e8dab37c65a0a80f4394d877db1e4d3c4343b59b4007e7193c075140e608a'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: 0x
  says: a permit signed by a test key for the named owner is accepted and returns nothing
  for:
  - evidence-1
  - what
- id: permit-owner
  call: '0x0b0f29f0325227e3b2868d789239194b1a5c36fc'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e90000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b93b9acf83520c1941ec22e3057c70c5715eeccc70e2f8c0dad78fad63d5d292a364e8dab37c65a0a80f4394d877db1e4d3c4343b59b4007e7193c075140e608a'
  reverts_with: '0x4b800e46'
  says: the same signature with one signed field changed reverts ERC2612InvalidSigner
  for:
  - evidence-1
- id: permit-wrong-owner
  call: '0x0b0f29f0325227e3b2868d789239194b1a5c36fc'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b93b9acf83520c1941ec22e3057c70c5715eeccc70e2f8c0dad78fad63d5d292a364e8dab37c65a0a80f4394d877db1e4d3c4343b59b4007e7193c075140e608a'
  reverts_with: '0x4b800e46'
  says: a signature by a key that is not the named owner reverts ERC2612InvalidSigner
  for:
  - evidence-1
- id: permit-empty
  call: '0x0b0f29f0325227e3b2868d789239194b1a5c36fc'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: a signature that recovers no address reverts ECDSAInvalidSignature
  for:
  - justification
  - what
- id: permit-allowance
  call: '0x00000000000000000000000000000000000000aa'
  data: '0x12345678'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x6100e461008c600039600060006100e460006000730b0f29f0325227e3b2868d789239194b1a5c36fc5af15063dd62ed3e60e01b6000527370997970c51812dc3a010c7d01b50e0d17dc79c860045273000000000000000000000000000000000000beef6024526020600060446000730b0f29f0325227e3b2868d789239194b1a5c36fc5afa5060206000f3d505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b93b9acf83520c1941ec22e3057c70c5715eeccc70e2f8c0dad78fad63d5d292a364e8dab37c65a0a80f4394d877db1e4d3c4343b59b4007e7193c075140e608a'
  is: '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: a helper that calls permit and then reads allowance gets the signed value back
  for:
  - evidence-1
  - what
- id: approve-allowance
  call: '0x00000000000000000000000000000000000000bb'
  data: '0x12345678'
  override:
    '0x00000000000000000000000000000000000000bb':
      code: '0x61004461008c6000396000600061004460006000730b0f29f0325227e3b2868d789239194b1a5c36fc5af15063dd62ed3e60e01b6000527300000000000000000000000000000000000000bb60045273000000000000000000000000000000000000beef6024526020600060446000730b0f29f0325227e3b2868d789239194b1a5c36fc5afa5060206000f3095ea7b3000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000007'
  is: '0x0000000000000000000000000000000000000000000000000000000000000007'
  says: a helper that calls approve and then reads allowance gets the value it approved
  for:
  - evidence-1
  - what
- id: approve-direct
  call: '0x0b0f29f0325227e3b2868d789239194b1a5c36fc'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '1000'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: approve called by an account sets its own allowance and returns true
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0b0f29f0325227e3b2868d789239194b1a5c36fc'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: precompile
  bytecode: '0x0b0f29f0325227e3b2868d789239194b1a5c36fc'
  has: 5b5f6001888888886040515f81526020016040526040516114299493929190611e58565b6020604051602081039080840390855afa
  says: the code's only call to another address is a STATICCALL to precompile 0x01, given all gas
  for:
  - evidence-1
- id: ecdsa-err
  bytecode: '0x0b0f29f0325227e3b2868d789239194b1a5c36fc'
  has: f645eedf
  says: the code carries ECDSAInvalidSignature(), the revert an empty recovery gives
  for:
  - evidence-1
- id: creation
  tx: '0xa2d90d906bfed21f3ad1b3b64b3fd7d6700ed93cea222163f7a13636a1bc2cda'
  ok: true
  says: the transaction that deployed the token succeeded
  for:
  - evidence-2
- id: mint
  logs: '0x0b0f29f0325227e3b2868d789239194b1a5c36fc'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 21420315
  to: 21420315
  count: 1
  has: 8d4aaef3a0190195d03598fe23cf87f22e860bba
  says: the constructor emitted one Transfer, minting the whole supply to that address
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0b0f29f0, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: KuKuJiao, an OpenZeppelin-5 ERC-20 with no verified source at Sourcify or Blockscout, so the card
    is bytecode evidence and a candidate. The refuter re-read the runtime: permit beside approve, exactly one STATICCALL
    to precompile 0x01 with all gas, no ERC-1271 branch, and approve works from a contract account, so only the
    signed approval is lost when a holder takes real code. The whole supply sits in a 1-of-1 Safe whose only owner
    is an EOA, so no EOA holds the token today; the card states that and keeps the impact at liveness. No logs in
    any sampled window and no activity in 90 days, so nothing fails under EIP-8151 with nobody migrating: a notice,
    not a rated finding. The chain answers KuKuJiao to name() while the family''s verified source declares Shifu;
    the card uses the chain name. The refuter agreed.'
- who: "reader-62"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A valid permit sets the allowance while a tampered, wrong-owner or empty signature reverts, approve from the caller succeeds, and no ERC-1271 selector exists in the runtime code."
  claims: "68c6535bab896a0e60967c92dde590fec833363afc62c4ceea1f4f6e1ef129c9"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the live permit accepted, its ERC2612InvalidSigner refusals for a changed field or wrong owner, and the supply held by one Safe proxy are all checked at the block"
  claims: "9e08b8dff29c4f247c7909e442b216c153011c05f799497f7f3de018050b3326"
related: []
---

## What happens

KuKuJiao is an ERC-20 token. A holder can approve a spender by ECDSA signature (permit) or by calling approve. An account with real code loses permit; approve still works, and an EIP-7702 delegation keeps signing. Its whole supply sits with one holder, a contract, so no EOA holds it today.

## Evidence

- [Code](https://etherscan.io/address/0x0b0f29f0325227e3b2868d789239194b1a5c36fc#code): permit recovers the signer with ECDSA and requires the named owner; approve needs no signature.
- [Deployment](https://etherscan.io/tx/0xa2d90d906bfed21f3ad1b3b64b3fd7d6700ed93cea222163f7a13636a1bc2cda) minted the whole supply to one address, a contract that still holds all of it.

## Reviewer notes

### Mechanism

permit (0xd505accf) rebuilds the EIP-712 digest from keccak256('Permit(address owner,address spender,uint256 value,uint256 nonce,uint256 deadline)'), the owner's nonce and the token's cached domain separator, then calls ECDSA.recover: a STATICCALL to precompile 0x01 with all gas. A zero word reverts ECDSAInvalidSignature(); a recovered address other than the owner reverts ERC2612InvalidSigner; else permit calls _approve(owner, spender, value), which the helper check reads back. approve(spender, amount) calls _approve(msg.sender, spender, amount) with no signature. No ERC-1271: no isValidSignature selector, and the only call to another address is that STATICCALL. Etherscan and Sourcify have no source for this address and Blockscout does not answer; Routescan shows a verified source declaring contract Shifu is ERC20, ERC20Burnable, Ownable, ERC20Permit and minting 100_000_000_000 * 10 ** 18 to the constructor's treasury. The token answers to name() KuKuJiao; the source's contract is Shifu, the study family's name.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271: absent. The runtime code has no isValidSignature selector (0x1626ba7e and the legacy 0x20c13b0b are absent) and its only call to another address is the STATICCALL to precompile 0x01, so a signer with code is never asked through its own code.
- Ruled out: Fixed gas on the recovery: none. The precompile call forwards GAS, so nothing here fails on activation day by itself.
- Ruled out: Proxy or upgrade path: none. The runtime code has no DELEGATECALL, and the dossier reads no proxy, no implementation slot and no admin beyond owner().
- Ruled out: Run on the node at the pinned block: a permit signed by a test key for owner 0x70997970C51812dc3A010C7d01b50e0d17dc79C8 succeeds with no return value; the same signature with one signed field changed reverts ERC2612InvalidSigner; an empty recovery (v, r and s zero) reverts ECDSAInvalidSignature.
- Ruled out: The sole holder is a contract: a 171-byte proxy whose VERSION() is 1.4.1 (the Safe proxy layout, masterCopy in slot 0), so no EOA holds the token at the block and permit is unused today. The card states this; the address is the token itself, in use as the token's ledger, not an implementation or a retired copy.
- Ruled out: Sender gas limits: the dossier lists no replay for this family and no transaction of this token fails on its sender's gas limit, so no gas-limit card is proposed here.
- Ruled out: The study's family table lists three different code hashes under this family, so its two other addresses are not byte-identical copies of this code; the header facts are this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
