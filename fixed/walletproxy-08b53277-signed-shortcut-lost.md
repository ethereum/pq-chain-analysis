---
id: walletproxy-08b53277-signed-shortcut-lost
format: 2
title: Wallet owner whose account takes real code loses signed relayed calls
status: confirmed
severity: INFORMATIONAL
justification: The owner loses only the signed paths, and only by moving its account to real code; direct calls
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x08b5327725f59798c29ab349d577f3a58a0b2e5c'
  name: WalletProxy
  code: verified
  code_url: https://etherscan.io/address/0x115a3e87e26e7d01fc47824838730bb64dd4b027#code
  proxy_of: '0x115a3e87e26e7d01fc47824838730bb64dd4b027'
  copies: 20
  family: 519f6fea7385fca781bd8c0d6830d010
  admin: '0x54151d644be79d2e432fb3bd351ff88b6c335550'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call the wallet directly from the owner and expect relayed calls and ERC-1271 signatures to stop once its
  account takes real code.
evidence_level: source
checks:
- id: proxy-slot
  storage: '0x08b5327725f59798c29ab349d577f3a58a0b2e5c'
  slot: '0x0'
  is: '0x000000000000000000000000115a3e87e26e7d01fc47824838730bb64dd4b027'
  says: slot 0 of the proxy holds the master copy
  for:
  - proxy_of
- id: proxy-delegate
  source: '0x08b5327725f59798c29ab349d577f3a58a0b2e5c'
  file: contracts/external/walletproxy.sol
  line: 65
  has: let success := delegatecall(
  says: the proxy delegatecalls the master copy it reads from slot 0
  for:
  - proxy_of
- id: master-copy
  call: '0x08b5327725f59798c29ab349d577f3a58a0b2e5c'
  fn: masterCopy()(address)
  is: '0x115a3E87e26E7d01FC47824838730bb64DD4b027'
  says: the proxy reports its master copy
  for:
  - proxy_of
- id: owner
  call: '0x08b5327725f59798c29ab349d577f3a58a0b2e5c'
  fn: owner()(address)
  is: '0x54151D644BE79d2E432Fb3bD351Ff88b6C335550'
  says: the wallet has one stored owner
  for:
  - what
  - whose
- id: owner-eoa
  code: '0x54151d644be79d2e432fb3bd351ff88b6c335550'
  is: empty
  says: the owner's account has no code at the block
  for:
  - what
- id: free-recover
  source: '0x115a3e87e26e7d01fc47824838730bb64dd4b027'
  file: contracts/wallets/SmartWallet05.sol
  line: 180
  has: address signer = ECDSA.recover(
  says: a relayed call's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: self-call
  source: '0x115a3e87e26e7d01fc47824838730bb64dd4b027'
  file: contracts/wallets/SmartWallet05.sol
  lines:
  - 303
  - 304
  has: abi.encodePacked(data, signer)
  says: the relayed call runs on the wallet itself with the recovered signer appended
  for:
  - evidence-1
  - what
- id: onlyowner
  source: '0x115a3e87e26e7d01fc47824838730bb64dd4b027'
  file: contracts/wallets/SmartWallet05.sol
  line: 143
  has: require(_msgSender() == owner
  says: onlyOwner compares the sender with the stored owner
  for:
  - evidence-2
- id: multicall
  source: '0x115a3e87e26e7d01fc47824838730bb64dd4b027'
  file: contracts/wallets/SmartWallet05.sol
  lines:
  - 308
  - 311
  has: onlyOwner
  says: multiCall is an owner-only function that makes the wallet's calls
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: caller-direct
  source: '0x115a3e87e26e7d01fc47824838730bb64dd4b027'
  file: contracts/wallets/SmartWallet02/ERC2771Context.sol
  line: 29
  has: return msg.sender;
  says: a caller that is not the wallet itself is its own sender, so the owner's direct call passes onlyOwner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: erc1271
  source: '0x115a3e87e26e7d01fc47824838730bb64dd4b027'
  file: contracts/wallets/SmartWallet05.sol
  line: 611
  has: ECDSA.recover(_hash, _signature) == owner
  says: isValidSignature accepts only an ECDSA signature by the owner
  for:
  - action
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x08b5327725f59798c29ab349d577f3a58a0b2e5c'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: wallet-nonce
  call: '0x08b5327725f59798c29ab349d577f3a58a0b2e5c'
  fn: nonce()(uint256)
  is: '0'
  says: the wallet's relayed-call counter reads 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-08b53277, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A wallet proxy: its owner''s relayed calls and ERC-1271 checks need an ECDSA signature, but the
    owner keeps every act by calling the wallet directly (multiCall is onlyOwner), and no setter rotates the key
    because no guardians are set. Moved from rotate-signer-before-migrating (PQ-17) to signed-shortcut-lost (PQ-19),
    INFORMATIONAL, re-rated from the old LOW. The wallet holds no ETH. The refuter agreed. A copy in use, 0x5c95da9f12924d0b7043d30ad3a395d68a02e7b2
    (about 0.0168 ETH), is listed on the task.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeFreeMetaTx recovers the signer by ECDSA (SmartWallet05.sol:180) and multiCall is also reachable by the owner directly via onlyOwner/_msgSender (143, ERC2771Context:29)"
  claims: "0fe39b28e203ea0c3502f5d535eaa05e365c48a9af1946524262e7dc8179950d"
related: []
---

## What happens

This wallet runs the calls of one stored owner, either sent directly or relayed with the owner's ECDSA signature. An owner whose account takes real code loses relayed calls and ERC-1271 signatures; an EIP-7702 delegation keeps working. It holds no ETH and no relayed call has run.

## Evidence

- [executeFreeMetaTx](https://etherscan.io/address/0x115a3e87e26e7d01fc47824838730bb64dd4b027#code) recovers the signer with ECDSA and runs the call as that signer.
- [multiCall](https://etherscan.io/address/0x115a3e87e26e7d01fc47824838730bb64dd4b027#code) takes the owner's direct call too: the caller is compared with the stored owner.

## Reviewer notes

### Mechanism

The address is a Gnosis-style WalletProxy (walletproxy.sol, lines 50-79) that delegatecalls the master copy kept in slot 0, the verified SmartWallet05. executeFreeMetaTx and executePaidMetaTx (lines 171-266) recover a signer with ECDSA and _executeMetaTx (296-306) calls the wallet itself with the signer appended; _msgSender returns that signer, so onlyOwner (142-145) passes when it is the stored owner. The owner's own direct call reaches the same onlyOwner functions (multiCall, upgradeMasterCopy, addGuardian), since _msgSender is msg.sender unless the caller is the wallet itself. isValidSignature (604-612) accepts only an ECDSA signature by the owner and never asks the owner as a contract.

### Checks

- Header facts: this address alone, at block 26,438,999; 20 addresses run this code.
- Ruled out: a path that locks the wallet: every onlyOwner function stays open to the owner by a direct call (multiCall, lines 308-323; upgradeMasterCopy, 556-563).
- Ruled out: an ETH exit limited to 2,300 gas: multiCall sends with a plain call forwarding all gas (line 653).
- Ruled out: recovery of the owner by guardians or 2FA: none is set at the block (no guardians, recoveryDelay 0), so it is not a way out here.
- Ruled out: an ERC-1271 path for an owner with code: isValidSignature (line 611) compares the recovered address with the owner and has none.
- Ruled out: the same code at 0x5c95da9f12924d0b7043d30ad3a395d68a02e7b2 (owner 0x5714aebb6897ef44b1f0d5c14b063aad6c568793, relayed-call counter 4, one guardian, 0.0168 ETH) is in use; it needs its own row.
- Ruled out: the row's old claim that the owner must rotate its key first: nothing here is lost by keeping the key, so this is a shortcut notice, not a rotation notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
