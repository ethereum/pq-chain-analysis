---
id: zklink-35d173cd-signature-rechecked
format: 2
title: zkLink block commits fail if a ChangePubKey owner takes real code
status: candidate
severity: HIGH
justification: An applied key change blocks commits if its owner takes real code; an upgrade fixes it, but only
  before exodus.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35d173cdfe4d484bc5985fda55fabad5892c7b82'
  name: ZkLink
  project: zklink
  label: 'zkLink Nova: Proxy'
  code: verified
  code_url: https://etherscan.io/address/0xa9b4ab2e78f93b340bbd6541b713b29b6b3bee3c#code
  proxy_of: '0xa9b4ab2e78f93b340bbd6541b713b29b6b3bee3c'
  copies: 2
  family: 2fd072fc11ed656fb34030a87dc54c22
  upgradeable: 'yes'
  admin: '0xfbd68679271fda6ca9bf6f20993cd39e20072753'
value:
  usd: 7606975
  whose: users
  basis: held
activity:
  txs_90d: 5963
impact: funds-locked
action: Upgrade the commit before any deposit can expire into exodus, so an applied ChangePubKey whose owner has
  real code cannot stop commits.
evidence_level: source
checks:
- id: commit
  source: '0xa9b4ab2e78f93b340bbd6541b713b29b6b3bee3c'
  file: cache/solpp-generated-contracts/ZkLink.sol
  line: 133
  has: CommitBlockInfo[] memory _newBlocksData) external active onlyValidator nonReentrant
  says: only an address in the validator set can commit blocks
  for:
  - evidence-1
  - what
- id: order
  source: '0xa9b4ab2e78f93b340bbd6541b713b29b6b3bee3c'
  file: cache/solpp-generated-contracts/ZkLink.sol
  line: 139
  has: require(storedBlockHashes[_totalBlocksCommitted] == hashStoredBlockInfo(_lastCommittedBlockData), "f1");
  says: each commit must extend the last committed block, so blocks are committed in order
  for:
  - evidence-1
  - what
- id: statehash
  source: '0xa9b4ab2e78f93b340bbd6541b713b29b6b3bee3c'
  file: cache/solpp-generated-contracts/ZkLink.sol
  line: 170
  has: createSlaverChainSyncHash(_previousBlock.syncHash, _newBlock.blockNumber, _newBlock.newStateHash, onchainOperationPubdataHash)
  says: the committed block carries its new L2 state hash and its operations' pubdata into the sync hash
  for:
  - justification
  - what
- id: k0
  source: '0xa9b4ab2e78f93b340bbd6541b713b29b6b3bee3c'
  file: cache/solpp-generated-contracts/ZkLink.sol
  lines:
  - 230
  - 239
  has: require(valid, "k0");
  says: a ChangePubKey whose witness fails verifyChangePubkey reverts the commit; without a witness the stored auth
    fact must match
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xa9b4ab2e78f93b340bbd6541b713b29b6b3bee3c'
  file: cache/solpp-generated-contracts/ZkLink.sol
  lines:
  - 386
  - 387
  has: return recoveredAddress == _changePk.owner;
  says: the ECDSA witness must recover to the account's L1 owner
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0xa9b4ab2e78f93b340bbd6541b713b29b6b3bee3c'
  file: cache/solpp-generated-contracts/zksync/Utils.sol
  line: 45
  has: return ecrecover(_messageHash, signV, signR, signS);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: exec-commit
  source: '0xa9b4ab2e78f93b340bbd6541b713b29b6b3bee3c'
  file: cache/solpp-generated-contracts/ZkLink.sol
  lines:
  - 415
  - 418
  has: storedBlockHashes[_executedBlockIdx],
  says: a block is executed only after it was committed
  for:
  - what
- id: exec-sync
  source: '0xa9b4ab2e78f93b340bbd6541b713b29b6b3bee3c'
  file: cache/solpp-generated-contracts/ZkLink.sol
  line: 266
  has: require(latestExecutedBlockNumber <= totalBlocksSynchronized, "d1");
  says: execution waits for the master chain's confirmation of the block
  for:
  - what
- id: deposit
  source: '0xa9b4ab2e78f93b340bbd6541b713b29b6b3bee3c'
  file: cache/solpp-generated-contracts/ZkLink.sol
  line: 310
  has: IERC20(_tokenAddress).safeTransferFrom(msg.sender, address(this), _amount);
  says: users' deposits are held by this contract
  for:
  - whose
- id: setauth
  source: '0x070fc04f6ce2cd1ffbc2ae1d6a381e46f467284f'
  file: cache/solpp-generated-contracts/ZkLinkPeriphery.sol
  lines:
  - 77
  - 80
  has: authFacts[msg.sender][_nonce] = keccak256(_pubkeyHash);
  says: an owner can authorise a ChangePubKey by its own call, without a signature
  for:
  - notes
- id: periphery
  call: '0x35d173cdfe4d484bc5985fda55fabad5892c7b82'
  fn: periphery()(address)
  is: '0x070fC04F6Ce2cd1FFBC2aE1d6a381E46f467284F'
  says: unknown selectors are delegated to this periphery
  for:
  - notes
- id: no1271-impl
  selector: '0xa9b4ab2e78f93b340bbd6541b713b29b6b3bee3c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 call
  for:
  - notes
- id: no1271-peri
  selector: '0x070fc04f6ce2cd1ffbc2ae1d6a381e46f467284f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the periphery has no ERC-1271 call
  for:
  - notes
- id: commit-tx
  tx: '0xbf9457edd4acbe0b2f0450f7c64b0de94d654b33bfe7edbeb0a9f4a185872392'
  to: '0x35d173cdfe4d484bc5985fda55fabad5892c7b82'
  ok: true
  says: a commit to this contract shortly before the block
  for:
  - evidence-2
- id: validator
  call: '0x35d173cdfe4d484bc5985fda55fabad5892c7b82'
  fn: validators(address)(bool)
  args:
  - '0x48184910dA6765111F2ea02D0182Fc95Be17E52d'
  is: true
  says: the sender of that commit is a validator
  for:
  - evidence-2
- id: validator-code
  code: '0x48184910da6765111f2ea02d0182fc95be17e52d'
  is: empty
  says: the validator is an account without code
  for:
  - evidence-2
- id: exodus
  call: '0x35d173cdfe4d484bc5985fda55fabad5892c7b82'
  fn: exodusMode()(bool)
  is: false
  says: the contract is active, not in exodus mode
  for:
  - notes
- id: committed
  call: '0x35d173cdfe4d484bc5985fda55fabad5892c7b82'
  fn: totalBlocksCommitted()(uint32)
  is: 38719
  says: 38,719 blocks are committed
  for:
  - notes
- id: gk-admin
  call: '0x35d173cdfe4d484bc5985fda55fabad5892c7b82'
  fn: getMaster()(address)
  is: '0xFBD68679271fDa6ca9bf6F20993Cd39E20072753'
  says: the proxy's master is the upgrade gatekeeper
  for:
  - evidence-3
- id: gk-managed
  call: '0xfbd68679271fda6ca9bf6f20993cd39e20072753'
  fn: managedContracts(uint256)(address)
  args:
  - 1
  is: '0x35D173cdfE4d484BC5985fDa55FABad5892c7B82'
  says: the gatekeeper manages this proxy
  for:
  - action
  - evidence-3
- id: gk-start
  source: '0xfbd68679271fda6ca9bf6f20993cd39e20072753'
  file: cache/solpp-generated-contracts/zksync/UpgradeGatekeeper.sol
  lines:
  - 57
  - 90
  has: managedContracts[i].upgradeTarget(newTarget);
  says: the gatekeeper's master starts and finishes upgrades of the managed contracts after the notice period
  for:
  - action
  - evidence-3
  - justification
- id: gk-master
  call: '0xfbd68679271fda6ca9bf6f20993cd39e20072753'
  fn: getMaster()(address)
  is: '0xF9f8794A2D9885C36D06aA25fc25a8cAda276B94'
  says: the gatekeeper's master
  for:
  - action
  - evidence-3
  - justification
- id: safe-threshold
  call: '0xf9f8794a2d9885c36d06aa25fc25a8cada276b94'
  fn: getThreshold()(uint256)
  is: 4
  says: the master is a Safe with threshold 4
  for:
  - evidence-3
- id: safe-owners
  call: '0xf9f8794a2d9885c36d06aa25fc25a8cada276b94'
  fn: getOwners()(address[])
  is:
  - '0xda9f561F0d8d7061fa47e47E352eAD6844Ae3272'
  - '0xd30898ECdc21C72250a5fd1dbD37FF7D63237Db5'
  - '0x4D9b22B92Ff9faFAc013f82faCA88BDa8E778cb5'
  - '0x22c89137525b593Dd2A18434348b550ffA5984Fe'
  - '0x2A2A180373391915738aB1F89a1B258893361964'
  - '0x5cDded5ea50aE7973943394De17aB51C365254Dd'
  says: the Safe has six owners
  for:
  - evidence-3
- id: notice
  call: '0x35d173cdfe4d484bc5985fda55fabad5892c7b82'
  fn: getNoticePeriod()(uint256)
  is: 0
  says: an upgrade needs no notice period
  for:
  - action
  - evidence-3
  - justification
- id: ready
  call: '0x35d173cdfe4d484bc5985fda55fabad5892c7b82'
  fn: isReadyForUpgrade()(bool)
  is: true
  says: the contract accepts an upgrade at the block
  for:
  - action
- id: rf-k1-src
  source: '0xa9b4ab2e78f93b340bbd6541b713b29b6b3bee3c'
  file: cache/solpp-generated-contracts/ZkLink.sol
  lines:
  - 236
  - 238
  has: authFacts[op.owner][op.nonce] == keccak256(abi.encodePacked(op.pubKeyHash))
  says: without a witness the same op passes when the owner's on-chain auth fact matches
  for:
  - what
- id: rf-witness-not-hashed
  source: '0xa9b4ab2e78f93b340bbd6541b713b29b6b3bee3c'
  file: cache/solpp-generated-contracts/ZkLink.sol
  line: 214
  has: onchainOperationPubdataHash = Utils.concatHash(onchainOperationPubdataHash, opPubData);
  says: only the op pubdata, not the witness, enters the hash committed and synced
  for:
  - what
- id: rf-setauth-src
  source: '0x070fc04f6ce2cd1ffbc2ae1d6a381e46f467284f'
  file: cache/solpp-generated-contracts/ZkLinkPeriphery.sol
  lines:
  - 77
  - 80
  has: authFacts[msg.sender][_nonce] = keccak256(_pubkeyHash);
  says: the owner can authorise its key change by its own call
  for:
  - what
- id: rf-periphery
  call: '0x35d173cdfe4d484bc5985fda55fabad5892c7b82'
  fn: periphery()(address)
  is: '0x070fC04F6Ce2cd1FFBC2aE1d6a381E46f467284F'
  says: unknown selectors go to this periphery
  for:
  - what
- id: rf-exodus-src
  source: '0x070fc04f6ce2cd1ffbc2ae1d6a381e46f467284f'
  file: cache/solpp-generated-contracts/ZkLinkPeriphery.sol
  lines:
  - 24
  - 29
  has: exodusMode = true;
  says: anyone sets exodus mode once the oldest open priority request has expired
  for:
  - what
- id: rf-cancel-only-deposits
  source: '0x070fc04f6ce2cd1ffbc2ae1d6a381e46f467284f'
  file: cache/solpp-generated-contracts/ZkLinkPeriphery.sol
  lines:
  - 40
  - 58
  has: increaseBalanceToWithdraw(op.owner, op.tokenId, op.amount);
  says: in exodus only open deposits are refunded; nothing releases L2 balances
  for:
  - notes
- id: rf-expiry-const
  source: '0xa9b4ab2e78f93b340bbd6541b713b29b6b3bee3c'
  file: cache/solpp-generated-contracts/zksync/Config.sol
  lines:
  - 46
  - 47
  has: 2592000;
  says: a priority request expires 2,592,000 blocks after it is made
  for:
  - action
  - what
- id: rf-open-request
  call: '0x35d173cdfe4d484bc5985fda55fabad5892c7b82'
  fn: totalOpenPriorityRequests()(uint64)
  is: 2
  says: two deposits are open at the block, so an expiry clock is running
  for:
  - action
  - what
- id: rf-is-ready-src
  source: '0xa9b4ab2e78f93b340bbd6541b713b29b6b3bee3c'
  file: cache/solpp-generated-contracts/ZkLink.sol
  line: 71
  has: return !exodusMode;
  says: the contract is ready for upgrade only outside exodus mode
  for:
  - action
  - justification
  - what
- id: rf-fpu13
  source: '0xfbd68679271fda6ca9bf6f20993cd39e20072753'
  file: cache/solpp-generated-contracts/zksync/UpgradeGatekeeper.sol
  line: 85
  has: require(mainContract.isReadyForUpgrade(), "fpu13");
  says: the gatekeeper refuses to finish an upgrade when the main contract is not ready
  for:
  - action
  - justification
  - what
- id: rf-gk-main
  call: '0xfbd68679271fda6ca9bf6f20993cd39e20072753'
  fn: mainContract()(address)
  is: '0x35D173cdfE4d484BC5985fDa55FABad5892c7B82'
  says: this proxy is the gatekeeper's main contract, whose readiness gates every upgrade
  for:
  - what
- id: rf-exodus-off
  call: '0x35d173cdfe4d484bc5985fda55fabad5892c7b82'
  fn: exodusMode()(bool)
  is: false
  says: the contract is active at the block
  for:
  - action
  - justification
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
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
- who: r-35d173cd, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: should be funds-locked, not liveness. L2 balances leave this contract only through executed
    blocks; exodus here only refunds uncommitted deposits; and once the oldest open deposit expires (2,592,000 blocks),
    anyone can activate exodus, after which the gatekeeper refuses the upgrade (fpu13, isReadyForUpgrade = !exodusMode),
    so the funds stay locked for good.; justification/action: ''a live upgrade can fix it'' holds only until exodus
    mode is activated; the card should say the upgrade must b (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'moved: zkLink Nova main contract (proxy of verified 0xa9b4...3bee3c, 1,568.8 ETH): validators commit blocks
    in order; a ChangePubKey with an ECDSA witness that the L2 already applied must recover to the account''s L1
    owner at commit (k0), with no ERC-1271. Moved from signed-shortcut-lost to signature-rechecked, PQ-15 (the L2
    relied on the witness before the on-chain check), LOW: the gatekeeper''s master (4-of-6 Safe that has acted,
    notice period 0) can upgrade while isReadyForUpgrade is true. Reader''s corrections on the refuter''s objections:
    impact liveness -> funds-locked (L2 balances leave only through executed blocks; once an open deposit expires,
    anyone can start exodus, which refunds only open deposits and makes the gatekeeper refuse upgrades, fpu13);
    what-2 now says commits revert only while the owner does not authorise the key by its own L1 call (the witness
    is not hashed, so the validator can resend after setAuthPubkeyHash), and that exodus can follow a deposit expiry;
    justification and action say the upgrade must land before exodus. Refuter''s checks added with an rf- prefix.
    Stays a candidate with the author''s two open questions (whether ChangePubKey ops ever reach this chain; whether
    a validator can omit the op), neither of which changes the rating. Resubmitted ACCEPTED.'
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A ChangePubKey witness must recover to the owner via plain ecrecover (Utils 45, ZkLink 386-387); the validator who commits cannot make the owner's code vouch; gatekeeper and Safe checked."
  claims: "599c350de8277a4ef5de3e1885ca958638c6f810ff4bf743113a8625a47b8a05"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "f0db95c02169e4da0525b584b67a6054c10e322c7eacbc70fbff81ce53c8b676"
related: [gnosissafe-f9f8794a-admin-owner-keys]
---

## What happens

zkLink's validators commit rollup blocks here. If a ChangePubKey's L1 owner takes real code and does not authorise the key by its own L1 call, commits revert; once a deposit expires, exodus can start and bars upgrades. Only the owner's own code could vouch, which the validator cannot make it do.

## Evidence

- [commitCompressedBlocks](https://etherscan.io/address/0xa9b4ab2e78f93b340bbd6541b713b29b6b3bee3c#code) is for validators, takes blocks in order and reverts when a ChangePubKey signature does not recover to the owner.
- A recent [commit](https://etherscan.io/tx/0xbf9457edd4acbe0b2f0450f7c64b0de94d654b33bfe7edbeb0a9f4a185872392) came from validator 0x4818…e52d, an account without code.
- The [gatekeeper](https://etherscan.io/address/0xfbd68679271fda6ca9bf6f20993cd39e20072753#code) upgrades this contract on its master's call, a 4-of-6 Safe, with a notice period of zero.

## Reviewer notes

### Mechanism

commitCompressedBlocks (ZkLink.sol 133-155, onlyValidator) must extend the last stored block (139) and walks the validator's list of on-chain operations. For a ChangePubKey (230-239) an ECRECOVER witness (382-388) must recover (Utils.sol 45, all gas forwarded) to op.owner, else "k0" reverts the commit. An empty witness needs authFacts[owner][nonce], written only by the owner's own setAuthPubkeyHash call (periphery 77-94). The commit carries the block's new L2 state hash and pubdata into the sync hash (170, 214) sent to master chain 9; execution needs the block committed (415-418) and confirmed (266). So the L2 has applied the key change on the signature before this contract checks it; an owner whose account took real code in between stops this chain's commits at that block. Admin: gatekeeper 0xfbd68679, Safe 0xf9f8794a; isReadyForUpgrade true. Validator 0x48184910 (no code) sent commit 0xbf9457ed at block 26,438,638.

Rated HIGH (R4, the owner, 2026-12-25): commits fail and funds lock without the update.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code; the dossier names no copy.
- Ruled out: ERC-1271: neither implementation nor periphery holds 0x1626ba7e or 0x20c13b0b.
- Ruled out: CREATE2 witness: no signature; nonce 0 only.
- Ruled out: Path closed: exodusMode false; 38,719 blocks committed.
- Ruled out: Use here: 37 commits in blocks 26,399,000-26,438,999 carried 205 deposits, 48 withdrawals, no ChangePubKey (decoded inputs).
- Ruled out: liveness only: L2 balances leave only through executed blocks; exodus refunds only open deposits and, once on, makes isReadyForUpgrade false so the gatekeeper refuses upgrades (fpu13): impact funds-locked (reader, on the refuter's objection).
- Ruled out: commits stop for good: the witness is not hashed, so if the owner sets its auth fact on L1 the validator can resend the block without it; only an owner who does not stops commits.

### Questions

- Does the operator ever route a ChangePubKey to this chain (op type 6 in commitCompressedBlocks input to 0x35d173cd, witness type 0)? None in the 37 commits above (BlockCommit topic 0x81a92942…).
- Can a validator commit the block without listing the ChangePubKey in onchainOperations, and would master chain 9 still confirm that sync hash? Then the validator alone gets past it (still HIGH).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
- 2026-12-25: re-rated LOW to HIGH (R4, the owner, 2026-12-25): commits fail and funds lock without the update.
- 2026-12-30: new code since block 26,584,145 (0x93cefbfd, 0xb4ff6ea1): the main source is the same, and the second contract lost only withdrawPendingBalanceWithCall. The finding is unchanged (#6541).
