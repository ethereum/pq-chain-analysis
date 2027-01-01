# Can a node of the Monero bridge save its bond from forged votes by leaving?

Asked by the census on #7316 for the three staking contracts. Run on a fork of block 26,750,000 (`Exit.t.sol`, output in `run.txt`).

**Not in time.** A bond is locked for 2,628,000 blocks after it was staked, about a year. At the block no node of the three contracts has passed that. Forged votes take the bond the whole time, and also while the node waits to leave after it has asked.

| Contract | First block at which any bond can leave | Wait after asking |
|---|---|--:|
| `0xb9939dc6` | 29,122,010 (about 25 November 2027) | 5,263 blocks |
| `0x72e19bc9` | 29,287,332 (about 18 December 2027) | 7,200 blocks |
| `0xcab94c7f` | 29,315,879 for asking (about 22 December 2027) | 165,600 blocks, 23 days |

On `0xcab94c7f` a node can ask only in a window of 216,000 blocks, 30 days, after each lock. Who misses it is locked for another 2,628,000 blocks.

**A member of the bridge's committee can't take its bond even after the lock,** until a quorum of the committee's own signatures replaces it. The registries of `0xb9939dc6` and `0x72e19bc9` have never replaced a committee. The one of `0xcab94c7f` did so once.

What the run did on each contract: a real committee member asks to leave, today and after the lock, and tries to take its bond. A new node with a test key stakes and asks to leave. Just before its wait ends, someone shows two votes signed with that key: the bond is gone and 100,000 ZFI are paid to him. Without the forged votes the node gets its 1,000,000 ZFI back.

Dates assume 12 seconds a block.
