---
id: tokengateway-edb0c764-signer-key
format: 2
title: "Token gateway pays withdrawals on one listed signer's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key drains it. The owner can stop it, unless the forged key is his own; a new gateway is needed."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  name: "TokenGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xedb0c764f813fe4622eadd202af77ca8ab16973c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x93713d9da791a369b9a2a32630f5dde645e8e625"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a gateway that checks a post-quantum signature before funding it."
evidence_level: source
checks:
- id: "entry"
  source: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  file: "contracts/TokenGateway.sol"
  lines: [82, 89]
  has: ") external nonReentrant whenNotPaused {"
  says: "withdrawTokens runs while the contract is not paused and restricts no submitter"
  for: [what, evidence-1, notes]
- id: "recover"
  source: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  file: "contracts/TokenGateway.sol"
  line: 99
  has: "address _signer = ECDSA.recover("
  says: "the signer of the withdrawal is recovered with OpenZeppelin ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "compare"
  source: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  file: "contracts/TokenGateway.sol"
  lines: [114, 116]
  has: "if (!signers[_signer]) {"
  says: "the recovered address must be in the stored signers mapping, else the call reverts with TokenGateway__InvalidSignature"
  for: [evidence-1, what, justification, action, notes]
- id: "pay"
  source: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  file: "contracts/TokenGateway.sol"
  lines: [129, 133]
  has: "IERC20(_token).safeTransfer(_receiver, _amount);"
  says: "an accepted withdrawal pays the token from the contract's own balance, and reverts if the balance is short"
  for: [what, notes]
- id: "libzero"
  source: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  file: "@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  lines: [142, 144]
  has: "if (signer == address(0)) {"
  says: "the library treats a recovery of zero as an invalid signature"
  for: [evidence-1, what]
- id: "librevert"
  source: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  file: "@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  line: 167
  has: "revert ECDSAInvalidSignature();"
  says: "recover reverts with ECDSAInvalidSignature on an invalid signature"
  for: [evidence-1, what]
- id: "addsigners"
  source: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  file: "contracts/TokenGateway.sol"
  lines: [170, 181]
  has: "function batchAddSigners(address[] calldata _signers) external onlyOwner {"
  says: "the owner can add signers"
  for: [evidence-2, what, notes]
- id: "removesigners"
  source: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  file: "contracts/TokenGateway.sol"
  lines: [183, 193]
  has: "function batchRemoveSigners("
  says: "the owner can remove signers"
  for: [evidence-2, what, justification, action, notes]
- id: "owner"
  call: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  fn: "owner()(address)"
  is: "0x93713d9da791a369b9a2a32630f5dde645e8e625"
  says: "the owner is 0x9371...e625"
  for: [evidence-2, what, whose, notes]
- id: "no-proxy"
  storage: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the EIP-1967 implementation slot is empty"
  for: [notes]
- id: "no-upgrade"
  selector: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo function"
  for: [notes]
- id: "ownersigner"
  call: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  fn: "signers(address)(bool)"
  args: ["0x93713d9da791a369b9a2a32630f5dde645e8e625"]
  is: true
  says: "the owner's own address is a signer"
  for: [evidence-2, what]
- id: "usdt"
  call: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  fn: "supportedTokens(address)(bool)"
  args: ["0xdac17f958d2ee523a2206206994597c13d831ec7"]
  is: true
  says: "USDT is a supported token"
  for: [what]
- id: "ethnot"
  call: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  fn: "supportedTokens(address)(bool)"
  args: ["0x0000000000000000000000000000000000000000"]
  is: false
  says: "ETH (address zero) is not a supported token"
  for: [what]
- id: "usdtbal"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xedb0c764f813fe4622eadd202af77ca8ab16973c"]
  is: 0
  says: "the contract holds 0 USDT"
  for: [what, whose]
- id: "ethbal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xedb0c764f813fe4622eadd202af77ca8ab16973c"]
  is: 0
  says: "the contract holds 0 ETH"
  for: [what, whose]
- id: "recover-funds"
  call: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  data: "0xf217ba6c0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000093713d9da791a369b9a2a32630f5dde645e8e625"
  from: "0x93713d9da791a369b9a2a32630f5dde645e8e625"
  is: "0x"
  says: "the owner can remove a signer"
  for: [evidence-2, justification, action]
- id: "recover-funds-other"
  call: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  data: "0xf217ba6c0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000093713d9da791a369b9a2a32630f5dde645e8e625"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-2, justification, action]
- id: "govrecover"
  source: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  file: "contracts/TokenGateway.sol"
  lines: [199, 212]
  has: "function governanceRecover("
  says: "the owner can move any ETH or token out without a signature"
  for: [evidence-3, whose, action, notes]
- id: pause-lifted
  call: "0x93713d9da791a369b9a2a32630f5dde645e8e625"
  data: "0x4d618e3b000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000004000000000000000000000000edb0c764f813fe4622eadd202af77ca8ab16973c000000000000000000000000edb0c764f813fe4622eadd202af77ca8ab16973c000000000000000000000000edb0c764f813fe4622eadd202af77ca8ab16973c000000000000000000000000edb0c764f813fe4622eadd202af77ca8ab16973c0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000024736c0d5b00000000000000000000000093713d9da791a369b9a2a32630f5dde645e8e62500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002416c38b3c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002416c38b3c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000045c975abb00000000000000000000000000000000000000000000000000000000"
  from: "0x93713d9da791a369b9a2a32630f5dde645e8e625"
  override:
    "0x93713d9da791a369b9a2a32630f5dde645e8e625":
      code: "0x60806040526004361061001d575f3560e01c80634d618e3b1461001f575b005b61003261002d366004610223565b610049565b60405161004092919061028a565b60405180910390f35b6060808467ffffffffffffffff8111156100655761006561034f565b60405190808252806020026020018201604052801561008e578160200160208202803683370190505b5091508467ffffffffffffffff8111156100aa576100aa61034f565b6040519080825280602002602001820160405280156100dd57816020015b60608152602001906001900390816100c85790505b5090505f5b858110156101d1578686828181106100fc576100fc610363565b90506020020160208101906101119190610377565b6001600160a01b031685858381811061012c5761012c610363565b905060200281019061013e91906103a4565b60405161014c9291906103e7565b5f604051808303815f865af19150503d805f8114610185576040519150601f19603f3d011682016040523d82523d5f602084013e61018a565b606091505b5084838151811061019d5761019d610363565b602002602001018484815181106101b6576101b6610363565b602090810291909101019190915290151590526001016100e2565b5094509492505050565b5f8083601f8401126101eb575f80fd5b50813567ffffffffffffffff811115610202575f80fd5b6020830191508360208260051b850101111561021c575f80fd5b9250929050565b5f805f8060408587031215610236575f80fd5b843567ffffffffffffffff8082111561024d575f80fd5b610259888389016101db565b90965094506020870135915080821115610271575f80fd5b5061027e878288016101db565b95989497509550505050565b604080825283519082018190525f906020906060840190828701845b828110156102c45781511515845292840192908401906001016102a6565b50505083810382850152845180825282820190600581901b830184018785015f5b8381101561034057601f1980878503018652825180518086525f5b8181101561031b578281018b01518782018c01528a01610300565b505f8682018b015296890196601f0190911690930187019250908601906001016102e5565b50909998505050505050505050565b634e487b7160e01b5f52604160045260245ffd5b634e487b7160e01b5f52603260045260245ffd5b5f60208284031215610387575f80fd5b81356001600160a01b038116811461039d575f80fd5b9392505050565b5f808335601e198436030181126103b9575f80fd5b83018035915067ffffffffffffffff8211156103d3575f80fd5b60200191503681900382131561021c575f80fd5b818382375f910190815291905056fea26469706673582212208f58eccbf1e51c8c884f44e912439172be603e9e7b607cf19d8dfcaf4fc722c664736f6c63430008180033"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  says: "from the owner's account, a listed signer, a pause is set and lifted again"
  for: [justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2acae-3a79-762a-89dd-e53a1a6b38d8, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawTokens pays on a listed signer's ecrecover; the owner can remove signers and recover funds, but a new gateway is needed; MEDIUM."
  claims: "97550b42e7848a2fdde3bdce45ee5353300b7224792b94f7cdb3cf1d1eaa3401"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The owner is a listed signer (ownersigner); pause, signer list and governanceRecover are onlyOwner; the pause-lifted rerun holds; the stop is stated only against the other signers' keys."
  claims: "30819c4aa527d72615143faf27a4dab9489e485633b8c79e3bd74f8cb42550fd"
related:
- tokengateway-edb0c764-rotate-signer-before-migrating
---

## What happens

This gateway pays USDT withdrawals that a listed signer signed with ECDSA. Its code restricts no submitter. It holds no USDT at this block. A quantum attacker who derives that key can sign whatever is deposited over to any address.

## Evidence

- [withdrawTokens](https://etherscan.io/address/0xedb0c764f813fe4622eadd202af77ca8ab16973c#code) needs the signer recovered with ECDSA to be in its signer list; a zero recovery reverts with ECDSAInvalidSignature.
- [batchAddSigners](https://etherscan.io/address/0xedb0c764f813fe4622eadd202af77ca8ab16973c#code) and batchRemoveSigners let the owner change the signer list; the owner, 0x9371...e625, has no code and is itself a signer.
- [governanceRecover](https://etherscan.io/address/0xedb0c764f813fe4622eadd202af77ca8ab16973c#code) lets the owner move any ETH or token out, to a new gateway.

## Reviewer notes

### Mechanism

withdrawTokens (82-134) requires a supported token, an unused order and an unpaused contract, recovers the signer of (token, amount, receiver, user, order, this contract) with OpenZeppelin ECDSA (99), requires signers[signer] (114), marks the order and pays. batchAddSigners, batchRemoveSigners and governanceRecover are the owner's: removing the signers ends the forgery and governanceRecover moves the funds, while a new gateway that checks another scheme is still needed. That holds against the other signers' keys only. The owner is a listed signer too, and whoever derives his key can lift a pause, name signers and move the funds. Not a proxy. Rated MEDIUM (exposure rubric, step 3).

### Checks

- eth_getCode at block 26,700,000: 4,979 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x93713d9da791a369b9a2a32630f5dde645e8e625
- Etherscan for 0xedb0c764f813fe4622eadd202af77ca8ab16973c: verified, name TokenGateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a restriction on who may submit: withdrawTokens has none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed; the owner can remove signers and move funds, and a new gateway is the fix.
- 2027-01-01: the card said the owner can stop it. That fails when the forged key is the owner's own, found by skylenet's sweep (#7165) and run again here. MEDIUM stands.
