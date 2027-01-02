---
id: gnosissafe-8e51a91f-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can take the money of this 3-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x8e51a91ffa872d2cb9651f5bf310d9c3357716c0"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8e51a91ffa872d2cb9651f5bf310d9c3357716c0#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3542422
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0x8e51a91ffa872d2cb9651f5bf310d9c3357716c0"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x8e51a91ffa872d2cb9651f5bf310d9c3357716c0"
  fn: "getOwners()(address[])"
  is: ["0xf941d54a900e5bc73044b783e405fe14aba6359b", "0xdc60812e5559f1601807be79a48770a39e2f35db", "0x3b69035f18e923ad2144f775a6156931f9b15d2d", "0x58b6c6adfaa3e36ee9b5151208455e8bccf5a48d", "0xfe049e9cdc4978293dbf1655524a08dba399b76e"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xf941d54a900e5bc73044b783e405fe14aba6359b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xdc60812e5559f1601807be79a48770a39e2f35db"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x3b69035f18e923ad2144f775a6156931f9b15d2d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x58b6c6adfaa3e36ee9b5151208455e8bccf5a48d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xfe049e9cdc4978293dbf1655524a08dba399b76e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x8e51a91ffa872d2cb9651f5bf310d9c3357716c0"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x8e51a91ffa872d2cb9651f5bf310d9c3357716c0"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x8e51a91ffa872d2cb9651f5bf310d9c3357716c0"
  fn: "nonce()(uint256)"
  is: 130
  says: "the Safe has run 130 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x8e51a91ffa872d2cb9651f5bf310d9c3357716c0"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x8e51a91ffa872d2cb9651f5bf310d9c3357716c0"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x5c647ce0ae10658ec44fa4e11a51c96e94efd1dd"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8e51a91ffa872d2cb9651f5bf310d9c3357716c0"]
  is: 9524375679
  says: "the Safe holds 95.24 aEthcbBTC"
  for: [what, evidence-3]
- id: taken
  call: "0x8e51a91ffa872d2cb9651f5bf310d9c3357716c0"
  data: "0x6a7612020000000000000000000000005c647ce0ae10658ec44fa4e11a51c96e94efd1dd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000011bd9383f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3d84a60e0611f00aa58e8c23101e87942d0c2a9dba6422cef123457ded65b76cd462d15345f9c9467bf0d0781a4709895f57e189bd377febf2b80c04e20ff57931c058d33895e700c82897dd5a003255813c8e754101cd7f7a4adf29dd1b0996b6f57e6073cb0773cc2a5e09c68d771faecb95d7e57005f94bd707dd0697c1b10911c7e5665a43445e5286b51d029333137fa15c975fcad596b26a49e234e3299840e5e03456af04b1a23864c978e2b0ad56db796a472280e1b1db786974d4de1a5d01b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8e51a91ffa872d2cb9651f5bf310d9c3357716c0":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send 47.62 of the aEthcbBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x8e51a91ffa872d2cb9651f5bf310d9c3357716c0"
  data: "0x6a7612020000000000000000000000005c647ce0ae10658ec44fa4e11a51c96e94efd1dd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000011bd9383f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3d84a60e0611f00aa58e8c23101e87942d0c2a9dba6422cef123457ded65b76cd462d15345f9c9467bf0d0781a4709895f57e189bd377febf2b80c04e20ff57931c058d33895e700c82897dd5a003255813c8e754101cd7f7a4adf29dd1b0996b6f57e6073cb0773cc2a5e09c68d771faecb95d7e57005f94bd707dd0697c1b10911c7e5665a43445e5286b51d029333137fa15c975fcad596b26a49e234e3299840e5e03456af04b1a23864c978e2b0ad56db796a472280e1b1db786974d4de1a5d01b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x8e51a91ffa872d2cb9651f5bf310d9c3357716c0"
  data: "0x6a7612020000000000000000000000005c647ce0ae10658ec44fa4e11a51c96e94efd1dd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000011bd9383f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3d84a60e0611f00aa58e8c23101e87942d0c2a9dba6422cef123457ded65b76cd462d15345f9c9467bf0d0781a4709895f57e189bd377febf2b80c04e20ff57931c058d33895e700c82897dd5a003255813c8e754101cd7f7a4adf29dd1b0996b6f57e6073cb0773cc2a5e09c68d771faecb95d7e57005f94bd707dd0697c1b10911c7e5665a43445e5286b51d029333137fa15c975fcad596b26a49e234e3299840e5e03456af04b1a23864c978e2b0ad56db796a472280e1b1db786974d4de1a5d01b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8e51a91ffa872d2cb9651f5bf310d9c3357716c0":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x8e51a91ffa872d2cb9651f5bf310d9c3357716c0"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f941d54a900e5bc73044b783e405fe14aba6359b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x8e51a91ffa872d2cb9651f5bf310d9c3357716c0"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x8e51a91ffa872d2cb9651f5bf310d9c3357716c0"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f941d54a900e5bc73044b783e405fe14aba6359b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x8e51a91ffa872d2cb9651f5bf310d9c3357716c0"]
  is: [455720994076196, 104948069435724, 264185935765994, 8500, 8100, 3690995432765049789]
  says: "Aave counts $4.6M of this Safe's deposits and $1.0M of its debt"
  for: [what, justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3-of-5 Safe, five plain-key owners; three test keys send 47.62 aEthcbBTC, refused with real owners and one key short; no module or guard; Aave debt $1.0M; mixed whose stated."
  claims: "c76ff3e24e42847517d50fd180572db5fd9d3006d5c592f9457a580c540d90a4"
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take what it holds, above all 95.24 aEthcbBTC, less the $1.0M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x8e51a91ffa872d2cb9651f5bf310d9c3357716c0#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send 47.62 [aEthcbBTC](https://etherscan.io/address/0x5c647ce0ae10658ec44fa4e11a51c96e94efd1dd?a=0x8e51a91ffa872d2cb9651f5bf310d9c3357716c0) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x8e51a91ffa872d2cb9651f5bf310d9c3357716c0: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 3 priced tokens = $3,542,422, of it $3,541,479 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- Aave counts $4.6M of deposits against $1.0M of debt, so $3.5M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. The owners' accounts paid in $10.6M and took out $13.0M. 0xf91dc62e, whose ETH was most of the ETH an owner ran the Safe with, left $2.2M. So the owners' side has nothing left. Other accounts left $13.0M, the largest 0x724c9851 with $4.3M, and nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` kept, amounts recounted: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: `whose` left open and the card back to a candidate: the owners have nothing left in the Safe by what they paid in and took out (#6921).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
