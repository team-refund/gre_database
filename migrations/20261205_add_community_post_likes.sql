BEGIN;
CREATE TABLE public.community_post_likes (
    board_type varchar(30) NOT NULL,
    post_id bigint NOT NULL,
    user_id bigint NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
    CONSTRAINT community_post_likes_pkey PRIMARY KEY (board_type, post_id, user_id),
    CONSTRAINT community_post_likes_board_type_check CHECK (board_type IN ('free-posts', 'question-posts', 'dispute-posts'))
);
CREATE INDEX community_post_likes_user_id_idx ON public.community_post_likes(user_id);
COMMENT ON TABLE public.community_post_likes IS '세 게시판 공통 좋아요. 게시글 존재 확인과 게시글 삭제 시 정리는 애플리케이션에서 처리합니다.';
COMMIT;
