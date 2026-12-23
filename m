Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034709;
	b=DsbLYdfPm+D/kEkJ0MAVKQlWvEcum52V2GSE1CMlPb3sZeMC4Yb44iO+IkLQ6Hk6ZF5U
	 6nlDPqKI/STVg3b1LwwMt75VZazEQP/jVCKp3WMJHnUdoRC0gfYzQWl5BIiSxKSbkYmTR
	 eA9HbUaj3/yK0idhHt1oVIa9FUuy5B3abAXdMvtJXrzl+4LwtDfvzbybqXDUw9lBwvJxy
	 2YrirCw2SdfHCw+DTvd9cImJFm/LhN1HD30c06zWnXr583z6fOdH7DyrpNObAmI8FtX+n
	 x9ziPlZrHMohpmS9lgE/WdyeUCN52Mk9IR3YFFEzAVmnH9ecMXQ7ZI06ob1mJK5cwFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=cYn8Kyj0bmImo1vqRCW4fkVO6zsrkOyXcEaVcqtKvmU=;
	b=4WiYawPZEQxKbaWBR9kuUwTAbNYgH7Uk/DXG+oAU0ILrq81nT6laNOui7zTrQtWEM20a
	 pJXnfZ7KY+DILF7Ud/zKdy77ArG0InqBwKYsZoqaxQrt87/NrZiiptwASSkMkiWMDZ+GW
	 Oec5xXh0uftWMXlAg9k/QhZtxYFqCN3I1YkHxBAb0enxT4tU4U5qQw+irxlxTbD5vNyy3
	 jN1nY19XoVjGgtON2mJYNZyhn04agnsj9LgOSCC6xJXl3dG1QlvpXWL2mywwZH5osrHIw
	 ICwNP4Cu92nrx/C9pdwQF0Jd1SmxFL68tYJ6my0Gbj/ymlYe2PtNQB3NmM0mysKMZ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AAZcH/T5";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 547FA606A31A
	for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 14:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 547FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AAZcH/T5
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f79ad9e321so4468455ad.1
        for <sashiko-reviews@lists.linux.dev>; Wed, 23 Dec 2026 06:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798034709; x=1798639509; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cYn8Kyj0bmImo1vqRCW4fkVO6zsrkOyXcEaVcqtKvmU=;
        b=AAZcH/T5l4xD+N61IuQXAjyizIr8R7ugInQXlsUGXFlLZWpIIomgm4zZh4Hw/oWo5O
         rzZ9jyusAG2ltkbny5aUxxVlC1nHSJ5opDPF5qnRceTeOXRffBIwEgJ67JsxBxZPhyCK
         VpNBiCNjp4+sxjv5M0GNftTACXVtVCrX0vXWF636oWrgOcTojaB6hnfA/Rf/iKirh3p5
         G+xNxy1Hrsk7dViSTI3DabtDY7WbDBQsnqTp9swIWYOXusb0XYnnQX8Zya3Tcv547KS1
         q0ES/Ap6ij8UfvCePq9t2qjk8cMVg0BxGq24NUM+AefmwhhIx3jYe4DfZL/WBZuwye+E
         UrgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798034709; x=1798639509;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cYn8Kyj0bmImo1vqRCW4fkVO6zsrkOyXcEaVcqtKvmU=;
        b=sQnR30d2uepAiIlwENFYYvPw71Qj24EuQqzRqfHy9neJl8KKtKnX7m1pf8FbpcTplQ
         WZ860ZPzFyCGWCC5X0bQrNhs0Xq0DkrCGZpvH0ADSq8NCEnaDdZTsWN7wbcSrc4Jubl5
         mXLFKz4J/Y5DkX+Q73ggiIiSyMIZBbvnulbGYJAUHMkgNWPXf7wTVVeoWuEYlWIx9ml/
         s8NSYuUwEY8g34PuXuOhK0hk5NPV//ALScRyxcfl5o+I0J+Hgs4mHHS8S9nstCo0a0sA
         ll+uWu00D2HUcUmRQCMYwgqtzOcWcKPWrg5620vXZzbSrzXrKHvCq+hjr6Hp+c5VkBaD
         dm1g==
X-Forwarded-Encrypted: i=1; AL+hErEvGn//CwPuYapShGjVilxk4CFARhvL1YqEJmxEWs4f820LlQBOoOwgC9MGKElkBHS+3Xgz6BSF0upEIqvjXrs=@lists.linux.dev
X-Gm-Message-State: AB4q+uFhPPnEXgq2f73xERE9xWsgsQteogFpZ+BC+PggimTbmsHa/B0a
	pSgNSsN/AVi8w7r3K1IKSaM/n6NBcXpHWudqELGc2ie+uKJ5rMx7Kwo3ix2bxXdVnXk=
X-Gm-Gg: AZFdTZe2M+u237Jxvj0E8Bdl665gLrL/9eTRFfNxtSYoFBqvM3k5D3qwEJ7fGVfTMWZ
	Ct2emJXGZclDmZgzmifkyuGq7RgPWXZ8cJ3KYq8wqpyFRR4oAlxEl6EgKUsBGJMQ7wuG7DWfmF5
	k+94yNEqVzAHY3Oj1jgeK1dXXz7zFW0Z0kwl5B1ZJFmg0v/HJ02FieRTGypPBW74EYz+QiA6J0t
	w+Fq+8o3zv0CVEQna/X47HGU2wKvFfEzolmiOG5nHDWmU49PuXaZGlAAJJVVi61hPN57/W/CKw+
	+0DzENdFBOzf9LgwdMryda388NbIekv1Oqot5rIVHrtbGYpBY2CgsB1eM4fHQ3h2sIVUWEdqoSI
	7Mipq+cUwymz+Xqq7n9r1HoeQhNWFDf9/Pq9ocsLkfHx8RKaP9UfUi9D5GpXUIwLMrCEq96aYn/
	7Kooi044cuie6IqxBftgBsFlCXRfNyWj/QuNSekRNtPwgLlG9VRQcEY0yoTQhe+nSjfd8bi5q5l
	Q8Zg+id8SBx80rxkNeGfUZd6ZOjp0+y7BLN3JRIh+IOSDZNAdIk3n/erZctXnGQyU1mafYVOdJo
	6czgNZZ8OWXzjsItGjVrhkWOPpAsv7JGpcUmrofOaz6LZ0cDrI7EWlHbRXaoAOLgu7EdbA==
X-Received: by 2002:a17:902:fc8d:b0:2f7:15a7:5ec9 with SMTP id d9443c01a7336-2f772128baamr50772455ad.29.1798034708531;
        Wed, 23 Dec 2026 06:05:08 -0800 (PST)
Received: from [192.168.50.131] ([101.71.39.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7882f4b09sm24187205ad.33.2026.12.23.06.05.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 06:05:08 -0800 (PST)
Message-ID: <2d4f5f5e-9b70-4b71-9a3b-ad8bef470062@gmail.com>
Date: Wed, 23 Dec 2026 22:04:57 +0800
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 02/14] ext4: only drop es cache if extent changed
 during split
To: Ojaswin Mujoo <ojaswin@linux.ibm.com>, sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-2-4c55cd5fb5ae@linux.ibm.com>
 <sashiko-outbox-280187@kernel.org>
 <ayjTXU2lf9Qt-lyw@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
Content-Language: en-US
From: Zhang Yi <yizhang089@gmail.com>
In-Reply-To: <ayjTXU2lf9Qt-lyw@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/2026 3:21 PM, Ojaswin Mujoo wrote:
> On Sun, Dec 20, 2026 at 08:58:10AM +0000, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Medium] ext4: ex_changed cleared after partial insert ENOMEM in
>>    ext4_split_extent_at()
>> --
>>
>> commit 31606c5e83c1a98596d986bf610529c651c7ec30
>> Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>
>>
>> ext4: only drop es cache if extent changed during split
>>
>> This commit adds an ex_changed flag to ext4_split_extent_at() so that
>> ext4_es_remove_extent() is only called on error if the extent tree was
>> modified and not restored back to its original length.
>>
>>> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
>>> index a8d0a0aa1d11a..7fb48bbece43f 100644
>>> --- a/fs/ext4/extents.c
>>> +++ b/fs/ext4/extents.c
>>
>> [ ... ]
>>
>>> @@ -3319,13 +3322,15 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
>>>   fix_extent_len:
>>>   	ex->ee_len = orig_ex.ee_len;
>>>   	err = ext4_ext_dirty(handle, inode, path + path->p_depth);
>>> +	if (!err)
>>> +		ex_changed = false;
>>>   out:
>>>   	if (err || insert_err) {
>>>   		ext4_free_ext_path(path);
>>>   		path = err ? ERR_PTR(err) : ERR_PTR(insert_err);
>>>   	}
>>>   out_path:
>>> -	if (IS_ERR(path))
>>> +	if (IS_ERR(path) && ex_changed)
>>>   		/* Remove all remaining potentially stale extents. */
>>>   		ext4_es_remove_extent(inode, ee_block, ee_len);
>>>   	ext4_ext_show_leaf(inode, path);
>>
>> [Severity: Medium]
>> Can clearing ex_changed here skip ext4_es_remove_extent() even though
>> ext4_ext_insert_extent() already mutated the extent tree?
>>
>> ext4_ext_insert_extent() increments eh->eh_entries and writes newex into
>> the leaf before calling ext4_ext_correct_indexes() and ext4_ext_dirty().
>> Neither error path rolls back that insertion.
>>
>> On a root node (p_bh == NULL), ext4_ext_dirty() can fail with -ENOMEM
>> via ext4_mark_inode_dirty() -> __ext4_get_inode_loc() ->
>> ext4_sb_getblk().  Because ext4_split_extent_at() treats -ENOMEM as a
>> transient error, it jumps to fix_extent_len and restores ex->ee_len.
>>
>> Under errors=continue, if that rollback ext4_ext_dirty() succeeds,
>> ex_changed is cleared and ext4_es_remove_extent() is skipped.  That
>> leaves the extent status cache populated and out of sync with the
>> overlapping extents now in the tree.
> 
> Okay so this is a valid issue but the root cause seems to be an existing
> bug.
> 
> Apparently, ext4_ext_insert_extent() can return errors like ENOMEM after
> adding the extent to the leaf. This causes us to reach fix_extent_len:
> and then corrupt the extent tree because we restore the split extent
> while the other half has also been inserted. This patch only makes it so
> that we don't punch the es cache for this, but the underlying tree
> corruption is preexisting.
> 
> I think a cleaner approach might be that if ext4_ext_insert_extent()
> fails after inserting the extent, we shall remove the extent from
> the leaf.
> 
> Regardless, since this is a pre existing issue, I think we can fix it
> separately.
> 

Hi ojaswin,

I think the path reported by Sashiko does not actually result in an
ENOMEM return, since the lowest-level __getblk() call adds __GFP_NOFAIL.

However, given that other paths calling ext4_ext_getblk() do not add
__GFP_NOFAIL, this issue may still be worth attention. Perhaps a
separate fix later could pass EXT4_EX_NOFAIL to the
ext4_ext_insert_extent() call and ensure it propagates to all the bh
allocations inside, which seems relatively straightforward.

Thanks,
Yi.
