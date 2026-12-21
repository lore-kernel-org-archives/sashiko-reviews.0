Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864181;
	b=kROFf7Btde0RxVn9J68ESd7rRRAzWYND88hsC8Xvy/clLjazp4coif/2uYQfuLjq8cYk
	 u4UbqRO+ly2gTy/qW0Sr8q1RYlRBl1VCInRwb5lF9E+1m5fK9Z7YsgspyvvTvi2Zh8Wv/
	 fB/UnOzodaNOU2USHcI0LfVFJoxHihGJvxPqcvFofsR15PDm+hanMN6OzRrtIyqF4bQYt
	 fQD2Q44NrQC0kXwdTMuPdd5NbAFUeCtwyinwx0YHto4qskBuh0c5C0AwUnuKQyacfvBBi
	 vTQpH6haN0zno+qmRSxrlOgjgAf7Fav99tRCB0l5yNAMjbhSmG8ZFN8igv33KId9oFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=YcPVJCH9nRzdTWCyEYIxxweIFbPpxypTbaFbv3B6S2o=;
	b=L9iobSecpNAuLZemukTgi6y6PJmlxJMm9s8HlSQuPXJc+T5xumfcoKPGNQf7lLCm50H0
	 IA5oSkADshjN/IneYT+ws+R83swPr2kDbMn2I8hKYjFenHBOQ1F2kg0qTRLredDJmxKav
	 A0BcXVgV6AZW4ICF8Z1CKauFOhpH/HGnR+UbKANLxlMoAP/T2asLUo727J2I7XlQCYq3K
	 eNUfAaEnHqrh1Qlsae7ic4s+Df70KqRfXmgRPmqsuGiu3Pym/s4PulgGlbZVYZq8jPeZy
	 r0nLChzptnZ+zsPsMiZ6A+ne7pDcBLG4z1dEFjgisuINKxAd35ZbUiog1Oni1+vht+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dlcVAsj7;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC6F606A339
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 14:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC6F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dlcVAsj7
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so200373f8f.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 06:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797864179; x=1798468979; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YcPVJCH9nRzdTWCyEYIxxweIFbPpxypTbaFbv3B6S2o=;
        b=dlcVAsj7h8oiSpdxsuMS39sXFOH+lgSnOCJFsux+LK1rPI1UMo0pglxp/x64uKQB2x
         Tq8LgvaIO9lYd4COd7N55TSNLEMwd93IktVDBfb/lGMLmrw1LUcKwmc5tkk8B6fTSg1o
         V0LgA1LHQ5yOsy/on95EVcdlJuXgDgLSEC4ak=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864179; x=1798468979;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YcPVJCH9nRzdTWCyEYIxxweIFbPpxypTbaFbv3B6S2o=;
        b=ltbWErQ48CBl597QWtEqz0+oVYdzP3G8FfBY+3ne6Q+8WL5nrk8l8iFMHl2gTONeKP
         aRBzgzc5UD3dk4ESaKLXz3W4vnNNaKYyTetDzZfD0c+qUIZYUAbhX+b4ghObWRZHpc6Y
         +AtZehqWeY+AtsFNi8M3fB+oA5usII5i8jQUclurPUcoMSfT6xaO7e/b0POcEeG/Kiv4
         jsDCgReD7ESiBUHNtkkp+qkn7gPduPpoDXbLXiTcSFrqwXCaqslp7Lrci5pVRMmNOpwW
         7ujhozFqD7/5sKAML+xYSqvnplTBfguQyt8j6n5LWxMCtsCYFQM3b0xaXe0BQffk5faC
         V1MQ==
X-Gm-Message-State: AB4q+uEAxIlVUTRFDSdUagy6ezVWRDWmQFKlpT2+jXiQ+GHzyk1k2Xq2
	wGD0LCwBCZp64e1BObBIrgQsbs9nWCeQc0tme6FWDrzmV5Ak9G5RWmHe+guhhxDY9hV6O8Cf7Qy
	+XhynnBs=
X-Gm-Gg: AZFdTZdGNu8DlqytGLm6sko45N8e2Czu9dIwh7PX7U8SB3E5XhpUOPLEshCBqHAnoDp
	GNIGWlM8c2dgl8fjwNI1qJ88c8NN0p8P1Nnm5VnnN1ilkNETV9vQC4wmu8MutYrhz2zNC9B0JNS
	9vSqCEQuve6know3MWA92/ZYoQumwPHWA6WyRvsz1koME/zPuFV9crJyHRlFSILUizTem4gNFxO
	p0r2eUOzCHfyrGbLkbyoFpSH9Q8SYeBKIwVYy1/YTziXf+YPAyFC9eQjvJQ5nZCecShgTN9lzVH
	mZxC+ZhiMzDHu79VmEiUpuXtB7GufLJrrfOTfEl856WGQfSZvJ/6j/gDCmevTLv/saNKV8BSfm3
	u4+n9AKgbewNpON1gYwcyjW5KqnpPjfgntemgtTlCKbwYm3zb2qpTOINp0aN1nA7Z5u+Gnb3bE2
	6Gi7wMcIRiA+m7o7X2xEmBQhskTaHjWxdwOU61bfuVIDCe2sNY5FODKxQB/zsVoKRbSlI0bYHgn
	8KZl0EaRs87bKAkHEI7Ydl1X9DQ2vxypHmRkFYUnd/2GTMbUVlDSADMSkV6M4vRSIlSHPAqCA2M
	J5QgIJ5BGNqcn5ZBxcD3KVkSf0vhBi/ZLiH3olbTZ0IWu297iHC3fIeugpTmQZKzzyBX5w/m/bv
	4RLYY+0SrqdYqAxJhmPjSVVjm7MBiTItDJciV1CvEPj0aN7ZjJUyif0xhjZNN2Y2+1uj7LfFZ/H
	5ym4zynFQnGTdyV19ZtiVAyNDe2dZz8YW2SVQ2bOdei/YIKFgvsNOOAtGfhOa14/dcsOXYfJr0X
	eAnmtD8gw==
X-Received: by 2002:a05:6000:29d5:b0:4ef:eee0:2474 with SMTP id ffacd0b85a97d-4eff79a3e08mr377415f8f.13.1797864179156;
        Mon, 21 Dec 2026 06:42:59 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f460e1sm17683533f8f.16.2026.12.21.06.42.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:42:58 -0800 (PST)
Date: Mon, 21 Dec 2026 14:42:56 +0000
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org,
	David Stevens <stevensd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Thomas Andersson <thomas.andersson@gmail.com>,
	Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
Subject: Re: [PATCH 1/2] mm/mglru: actually full walk on memcg_full_walk
Message-ID: <ayk68C-rhhHm_HsL@chrisdown.name>
References: <cover.1797540904.git.chris@chrisdown.name>
 <aecb4711f69942b318211b87becbd12accf42f87.1797540904.git.chris@chrisdown.name>
 <sashiko-outbox-276318@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-276318@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

sashiko-bot@kernel.org writes:
>Should this be cond_resched_tasks_rcu_qs() to match shrink_many()?

Will fix in v2.

>Can calling shrink_one() directly here cause O(N * D) protection
>recalculations and ancestor cacheline contention?

shrink_one() already does that for every memcg that shrink_many() visits
in direct reclaim, so it's not new here. shrink_all() also only runs after
a whole attempt at every priority has reclaimed nothing, so I'd rather not
give it a different way of calculating protection from the path everything
else takes.

>Does this loop need to check should_abort_scan(lruvec, sc) and stop early?

It now stops on a signal for proactive reclaim, as shrink_many() does.
Stopping at the reclaim target is intended though given a full walk in
shrink_node_memcgs() doesn't stop there either, since the point of this
attempt is to get to every memcg rather than to whichever ones the iterator
reaches first.
