

module suiapp::suiapp;

use std::ascii::String;

public struct UserProfile has key  {
    id: UID,
    userName: String,
    bio: String,
    points: u64,
    follwers: u64,
    following: u64
}


public struct Post has key {
    id: UID,
    post: String,
    like: u64,
    points_generated: u64,
    retweet:u64
}


public fun new_user( userName: String, bio: String, ctx: &mut TxContext) {
    let user = UserProile{
        id: object::new::(ctx),
        username,
        bio,
        points : 0,
        followers: 0,
        following: 0,
        posts: vector::empty()

    };

    transfer::transfer(user,  ctx.sender())
}
public fun create_post(user: &mut UserProfile, post: String, ctx: &mut TxContext ) {
    let new_post : Post = Post{
        id: object::new( ctx),
        likes:0,
        reposts: 0,
        points_gen: 0,
        post,
    };

    user.posts.push_back(new_post.id.to_inner());
    user.points = user.point + 5;

    transfer:: public_share_object(new_post);
}