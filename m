Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556848;
	b=4fPuuOjLWaofdeF1Hz5AabxHoKygerA6G4PWD2ft/UPk0vhiTqrzmVKDQncEtIxYrXSj
	 ch39U8BuZUtcdXGemaDziypNVuROnVgeVfjCoOPM2IfnMJU/1i8oI/8mpcGtoDPmnPvFT
	 61heIL4fqchO41OKRzgQyBucQ3ohpCpoWrTycsT+e7Y1Sp66eJ8crvUGZIf2qW8x7R870
	 7mezUvZMwJ7ku4ApCNxZZuyv+r54273NlgW7y9q4bvmjSUR8jLwQY7ftMsx17P5Gpp9DO
	 8UrTDZ4hGEhfeE6Ahle/eh4f9dHT3Lecm+0o/YdVwWOsY7CygZVbPNXcgrACQ/2dHzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=SKLzHdfH8kfokfRb93LQxzSK+Uxy5bLPumDiz0+5xHE=;
	b=cndyVZC8Td3G1uoS5i91ZpSecEYr+dY+j0hKG8c9XA5M31/rVYOoRSSPuaZofDFuFeub
	 4zuDlVcz3uGJBmBP22h7EW3kzax3WyZ/HzEj60bgRGhKK8VNKOjbGPkJTDUBEx2jpr1EH
	 r4ra+I+SsekrIRv7u6bhcIdsbVgHq4Xbi/Ou1/EjxluVAxV5EdlZmf+LsHfoeNXjr9xsb
	 +DjA+MYhwxxlQ5QMshKBBaerJZJj9uwoCma85NEtkeDD6pNGQJw7z0fbzbEbHY+VlPYs/
	 g5QS8EDgFsYo8mZGeaJtvkneSC5xkc3B5HHmiEzQEHhsPMlqs1cbnO/AZ1b2pbvtZLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aadHiUsE;
	arc=none smtp.remote-ip=209.85.215.196
Received: from mail-pg1-f196.google.com (mail-pg1-f196.google.com [209.85.215.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B2B606A32C
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 01:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9B2B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aadHiUsE
Received: by mail-pg1-f196.google.com with SMTP id 41be03b00d2f7-ce3f51d444aso97313a12.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 17:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797556847; x=1798161647; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SKLzHdfH8kfokfRb93LQxzSK+Uxy5bLPumDiz0+5xHE=;
        b=aadHiUsE0Zr8TS8hfMZCC0RMm5HNl/qkRt2gRjDEy+EgPFp9O9942zRJj+GpwjTFvT
         0Bw4mOG9HPBf5Brz4VEbmj7OAfR+X+B5k351N+RJPT2ou3EukyfrQV9PozvmFEk+BcxI
         Pf6Q49GmAAzCYIVaSeXdwugv213HfWRVa/9WwO+uzlzVn/4wd42G6o4rzdhVrHYtaC6a
         +TOvzrpgR5i0QfCI9Tq5FfmVFKuBQONKi4KlKBZxf3H7v0Uo4he3gbboRvJVVQikvDoR
         C1M775oO2kIch6LknzObrJFk6JyRiq2j6VKm7e+fM5372MzLFg+TjefBOO8KLa8GGgtP
         6sCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797556847; x=1798161647;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SKLzHdfH8kfokfRb93LQxzSK+Uxy5bLPumDiz0+5xHE=;
        b=R624l6QAnhfhtaDcIDoW9zZ8B/YAHh084/9sgTqxwxdwLcha8cHC5zUdCu4fQJ+gml
         iCl5uCC1aqPBIWp/UXfDF3He/i4RjUO6TlAQC7dOVwlRFyV7wwyqxexrLPFsbFMg71Te
         fp5o8bXSstsbxFU5tdRzxgEhtOrtVGitiXOmqUIDFd/sDN0RPayEuACUCs8JK3kFA5tS
         Ml9R2d0gRxfvR12m2ndb3a7Sah0xLQCv42+xycU+YhUYFAGrFotfzUhSjN+Ja9hsr2fe
         XU3gIJtAf72VTvsFn1ghG/YGCBsspxT8gCEg7oA7Q55KjRf2w+8RQLJPASxACncdzzOp
         VEsA==
X-Forwarded-Encrypted: i=1; AL+hErFeE/pNvBayLeacX4fgeG0lsMy6f2HSixeLiE0C21i9BzFOVhUm1IvzjBEIAeOXRN8/kuDJ0Sy9eS+7PVMEPfk=@lists.linux.dev
X-Gm-Message-State: AB4q+uGsDujXmPydhOrgDn6ZxR7DCiaDVYbCfCADLZ4qmmgxGbGAAm6A
	LZUlDyc//jGsEaF1/HT8fpOmYXuOUsbOm1u0ORGHyYoJtCwDvdo59CEo
X-Gm-Gg: AZFdTZcwCz5vApZQgJqVFMok5mTKvmPnNwdnCwk/Z7KUwCPp59zacN8M3cvKyxUDR/2
	yP5ru+bOPVrrB1Hia8K5r/Y6/gIsM1M9M+DGL4aEg6gZPxX21AphKknqWClXGk2ZkSTHRk8GliH
	gTz8yfcSLVmnb+UYlsMXe5GLRbk5uLfnDcEA7dUX5Z7GLCzyFxAI6ibPAMnbPsnw4gJbYtjjus2
	6l2KAd2x28IaMvh3V3pSL66iIxRPJbqGdJEOteogBTSWRmWp6RhKgppAtZZx7dt+C6ptbWXMk3N
	QuOdL3urtRb/KGw5CquocnHglKRZLnIGFgMlMMmdslSWtHfTE/Nc1LTfvwwPOnFgMUA1P8vZWNk
	rvjHqCaMNwh0SArbtHLMy9Zj7FmAjUT/1wD4nsv/0QUNPElEJ1aHBujrcKjOJ6V+I07MzY6pe9B
	ocaZdBVbccFReVdOech8AcZqRAjCUfGH9tnZILnOciVo5savTathRWTyyEb3c8Ceo8J67M1qk53
	32YRJNqIX+SOnTqIvDC+mH0SCR0wkjuvkCy2nQbJp0WnZyR14wr5Pb7jhGnmR0SKwNwfznrRMfE
X-Received: by 2002:a05:6a21:458f:b0:425:9818:6090 with SMTP id adf61e73a8af0-4295f461d14mr4153388637.18.1797556847070;
        Thu, 17 Dec 2026 17:20:47 -0800 (PST)
Received: from [127.0.1.1] ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce403c9413csm904222a12.8.2026.12.17.17.20.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:20:46 -0800 (PST)
Message-ID: <6b248a6e.b93fc903.299fab.cf58@mx.google.com>
Date: Thu, 17 Dec 2026 17:20:46 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: sashiko-bot@kernel.org
Cc: linux-ext4@vger.kernel.org, sashiko-reviews@lists.linux.dev,
 Theodore Ts'o <tytso@mit.edu>
Subject: Re: [PATCH v6] ext4: don't lose the split error when restoring the
 extent length
In-Reply-To: <sashiko-outbox-275818@kernel.org>
References: <20261217174334.1082289-1-yifeichu24@gmail.com>
 <sashiko-outbox-275818@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thanks for catching this.  You're right: removing the fix_extent_len label
together with the two restore statements broke the restore on the
-ENOSPC/-EDQUOT/-ENOMEM insert-error fall-through path.  I've restored
those statements and removed only the label; v7 is on its way.

Thanks,
Yifei
